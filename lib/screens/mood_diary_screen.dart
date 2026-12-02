import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_settings.dart';
import '../core/cheiro_timing.dart';
import '../core/mood_diary.dart';
import '../core/root_profiles.dart' show L;
import '../core/user_profile.dart';
import '../core/voice_answers.dart';

/// Private mood diary: how did today feel, and did it match the day mood?
class MoodDiaryScreen extends StatefulWidget {
  const MoodDiaryScreen({super.key});

  @override
  State<MoodDiaryScreen> createState() => _MoodDiaryScreenState();
}

class _MoodDiaryScreenState extends State<MoodDiaryScreen> {
  static const _pref = 'mood_diary_v1';
  static const _faces = ['😞', '😕', '😐', '🙂', '😄'];
  static const _feelEn = ['Very low', 'Low', 'Okay', 'Good', 'Very good'];
  static const _feelHi = ['बहुत उदास', 'कमज़ोर', 'ठीक-ठाक', 'अच्छा', 'बहुत अच्छा'];

  Map<String, DiaryEntry> _data = {};
  int _feel = 0;
  final _note = TextEditingController();
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    UserProfile.instance.ensureLoaded();
    _load();
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final p = await SharedPreferences.getInstance();
      _data = MoodDiary.decode(p.getString(_pref));
    } catch (_) {}
    final e = _data[MoodDiary.key(DateTime.now())];
    if (e != null) {
      _feel = e.feel;
      _note.text = e.note;
    }
    if (mounted) setState(() => _loaded = true);
  }

  Future<void> _save(AppSettings s) async {
    if (_feel == 0) return;
    _data[MoodDiary.key(DateTime.now())] = DiaryEntry(_feel, _note.text.trim());
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_pref, MoodDiary.encode(_data));
    } catch (_) {}
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(s.t(const L('Saved on this phone.', 'इस फ़ोन में सेव हो गया।')))));
  }

  Future<void> _clear(AppSettings s) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(s.t(const L('Clear the diary?', 'डायरी साफ़ करें?'))),
        content: Text(s.t(const L('All diary entries on this phone will be removed.',
            'इस फ़ोन की सारी डायरी हट जाएगी।'))),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(s.t(const L('Cancel', 'रहने दें')))),
          TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(s.t(const L('Clear', 'साफ़ करें')))),
        ],
      ),
    );
    if (ok != true) return;
    _data = {};
    _feel = 0;
    _note.clear();
    try {
      final p = await SharedPreferences.getInstance();
      await p.remove(_pref);
    } catch (_) {}
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final s = AppLang.of(context);
    final hi = s.hindi;
    final dob = UserProfile.instance.dob;
    final today = DateTime.now();
    final feelNames = hi ? _feelHi : _feelEn;

    TimingMood? todayMood;
    int? m, b;
    if (dob != null) {
      m = VoiceAnswers.mulank(dob);
      b = VoiceAnswers.bhagyank(dob);
      todayMood = CheiroTiming.day(dob, DateTime(today.year, today.month, today.day), m, b).mood;
    }

    // Compare saved days with the mood of those days.
    var total = 0, hit = 0;
    final rows = <Widget>[];
    final keys = _data.keys.toList()..sort((a, b) => b.compareTo(a));
    for (final k in keys) {
      final e = _data[k]!;
      final d = DateTime.tryParse(k);
      if (d == null) continue;
      TimingMood? mood;
      if (dob != null) {
        mood = CheiroTiming.day(dob, d, m!, b!).mood;
        total++;
        if (MoodDiary.matches(mood, e.feel)) hit++;
      }
      if (rows.length < 14) {
        rows.add(ListTile(
          dense: true,
          leading: Text(_faces[e.feel - 1], style: const TextStyle(fontSize: 26)),
          title: Text('${d.day}/${d.month}/${d.year}  -  ${feelNames[e.feel - 1]}'),
          subtitle: Text([
            if (mood != null) '${s.t(const L('Day mood', 'दिन का मूड'))}: ${s.t(CheiroTiming.moodName[mood]!)}',
            if (e.note.isNotEmpty) e.note,
          ].join('\n')),
        ));
      }
    }
    final streak = MoodDiary.streak(_data, today);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.t(const L('Mood Diary', 'मूड डायरी'))),
        actions: [
          if (_data.isNotEmpty)
            IconButton(
              tooltip: s.t(const L('Clear the diary', 'डायरी साफ़ करें')),
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _clear(s),
            ),
        ],
      ),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(14),
              children: [
                Text(
                  s.t(const L('How did today feel?', 'आज का दिन कैसा लगा?')),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                if (todayMood != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                        '${s.t(const L('Day mood from your numbers', 'आपके अंकों से दिन का मूड'))}: ${s.t(CheiroTiming.moodName[todayMood]!)}'),
                  ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 1; i <= 5; i++)
                      InkWell(
                        borderRadius: BorderRadius.circular(30),
                        onTap: () => setState(() => _feel = i),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _feel == i ? const Color(0xFFF3DFA2) : null,
                            border: Border.all(
                                color: _feel == i
                                    ? const Color(0xFFB8860B)
                                    : Colors.black12),
                          ),
                          child: Text(_faces[i - 1], style: const TextStyle(fontSize: 30)),
                        ),
                      ),
                  ],
                ),
                if (_feel > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Center(child: Text(feelNames[_feel - 1])),
                  ),
                const SizedBox(height: 10),
                TextField(
                  controller: _note,
                  maxLines: 3,
                  maxLength: 300,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    hintText: s.t(const L('A line about your day (optional)',
                        'अपने दिन के बारे में एक लाइन (वैकल्पिक)')),
                  ),
                ),
                FilledButton.icon(
                  onPressed: _feel == 0 ? null : () => _save(s),
                  icon: const Icon(Icons.check),
                  label: Text(s.t(const L('Save today', 'आज सेव करें'))),
                ),
                const SizedBox(height: 14),
                if (streak > 0)
                  Text('${s.t(const L('Days in a row', 'लगातार दिन'))}: $streak',
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                if (total >= 5)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(s.t(L(
                        'Your diary agreed with the day mood on $hit of $total days. A small count only shows a pattern for you to watch, it proves nothing.',
                        'आपकी डायरी $total में से $hit दिन दिन के मूड से मिली। कम दिनों की गिनती सिर्फ़ देखने के लिए है, इससे कुछ साबित नहीं होता।'))),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(s.t(const L(
                        'Write for 5 days and the app will show how your days matched the day mood.',
                        '5 दिन लिखिए, फिर ऐप दिखाएगा कि आपके दिन दिन के मूड से कितने मिले।'))),
                  ),
                const Divider(height: 24),
                ...rows,
                const SizedBox(height: 8),
                Text(
                  s.t(const L(
                      'Your diary stays only on this phone. It is a mood guide for self-reflection, not a prediction of events.',
                      'आपकी डायरी सिर्फ़ इसी फ़ोन में रहती है। यह ख़ुद को समझने के लिए मूड-गाइड है, घटनाओं की भविष्यवाणी नहीं।')),
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
    );
  }
}
