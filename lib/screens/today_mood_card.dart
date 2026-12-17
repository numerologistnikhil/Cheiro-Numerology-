import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../core/app_settings.dart';
import '../core/cheiro_timing.dart';
import '../core/mood_share_card.dart';
import '../core/root_profiles.dart' show L;
import '../core/user_profile.dart';
import '../core/voice_answers.dart';
import 'cheiro_timing_screen.dart';
import 'profile_screen.dart';

/// Home card: the mood of today and a plan for the coming week. It is about
/// moods only, never about events. It needs the date of birth in the profile.
class TodayMoodCard extends StatefulWidget {
  const TodayMoodCard({super.key});

  @override
  State<TodayMoodCard> createState() => _TodayMoodCardState();
}

class _TodayMoodCardState extends State<TodayMoodCard> {
  static const _daysEn = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
  ];
  static const _daysHi = [
    'सोम', 'मंगल', 'बुध', 'गुरु', 'शुक्र', 'शनि', 'रवि'
  ];

  @override
  void initState() {
    super.initState();
    UserProfile.instance.ensureLoaded();
  }

  Future<void> _share(AppSettings s, DateTime today, int root, String mood,
      String tone) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final hi = s.hindi;
      final bytes = await MoodShareCard.png(
        title: s.t(const L("Today's mood", 'आज का मूड')),
        date: _dayName(today, hi),
        root: root,
        mood: mood,
        tone: tone,
        footer: s.t(const L(
            'A mood guide for planning, not a prediction of events. Made with Ank Dhara.',
            'योजना के लिए मूड-गाइड, घटनाओं की भविष्यवाणी नहीं। अंक धारा से बना।')),
        hindi: hi,
      );
      if (bytes == null) throw Exception('no picture');
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}/ankdhara_mood.png');
      await f.writeAsBytes(bytes, flush: true);
      await Share.shareXFiles([XFile(f.path, mimeType: 'image/png')],
          text: s.t(const L("My mood today, from Ank Dhara",
              'अंक धारा से मेरा आज का मूड')));
    } catch (_) {
      messenger.showSnackBar(SnackBar(
          content: Text(s.t(const L('Could not make the picture. Please try again.',
              'तस्वीर नहीं बन सकी। कृपया फिर कोशिश करें।')))));
    }
  }

  String _dayName(DateTime d, bool hi) =>
      '${hi ? _daysHi[d.weekday - 1] : _daysEn[d.weekday - 1]} ${d.day}/${d.month}';

  Future<void> _pickDob(BuildContext context) async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 30, 1, 1),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (d == null) return;
    final u = UserProfile.instance;
    await u.save(name: u.name, dob: d, mobile: u.mobile);
  }

  /// First-time card: one tap to get the numbers and the mood of today.
  Widget _welcome(BuildContext context, AppSettings s) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 10, 12, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF0),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE7D6A8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.t(const L('Know your numbers in 10 seconds', '10 सेकंड में अपने अंक जानिए')),
            style: const TextStyle(
                fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF5A430F)),
          ),
          const SizedBox(height: 6),
          Text(
            s.t(const L(
                'Pick your date of birth. You get your Mulank, Bhagyank and the mood of today. Free, and it stays on this phone.',
                'अपनी जन्म तारीख़ चुनिए। आपको मूलांक, भाग्यांक और आज का मूड मिलेगा। मुफ़्त, और सिर्फ़ इसी फ़ोन में रहता है।')),
            style: const TextStyle(fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 10),
          Row(children: [
            FilledButton.icon(
              onPressed: () => _pickDob(context),
              icon: const Icon(Icons.cake_outlined, size: 18),
              label: Text(s.t(const L('Pick my date of birth', 'मेरी जन्म तारीख़ चुनिए'))),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => const ProfileScreen())),
              child: Text(s.t(const L('Add all details', 'पूरी जानकारी'))),
            ),
          ]),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppLang.of(context);
    return AnimatedBuilder(
      animation: UserProfile.instance,
      builder: (context, _) {
        final dob = UserProfile.instance.dob;
        if (dob == null) return _welcome(context, s);
        final hi = s.hindi;
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final m = VoiceAnswers.mulank(dob);
        final b = VoiceAnswers.bhagyank(dob);
        final p = CheiroTiming.day(dob, today, m, b);

        String? best;
        final careful = <String>[];
        for (var i = 1; i <= 6; i++) {
          final d = today.add(Duration(days: i));
          final q = CheiroTiming.day(dob, d, m, b);
          if (q.mood == TimingMood.favourable && best == null) {
            best = _dayName(d, hi);
          }
          if (q.mood == TimingMood.careful && careful.length < 2) {
            careful.add(_dayName(d, hi));
          }
        }

        final moodName = s.t(CheiroTiming.moodName[p.mood]!);
        final tone = s.t(CheiroTiming.rootTone[p.root]!);
        final week = StringBuffer();
        week.write(best == null
            ? s.t(const L('No special start day this week, so keep steady effort.',
                'इस हफ़्ते कोई ख़ास शुरुआत का दिन नहीं, इसलिए लगातार मेहनत रखें।'))
            : '${s.t(const L('Good day to start something', 'कुछ शुरू करने का अच्छा दिन'))}: $best');
        if (careful.isNotEmpty) {
          week.write('\n${s.t(const L('Go slowly on', 'धीरे चलें'))}: ${careful.join(', ')}');
        }

        return Container(
          margin: const EdgeInsets.fromLTRB(12, 10, 12, 0),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBF0),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE7D6A8)),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => const CheiroTimingScreen())),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          s.t(const L("Today's mood", 'आज का मूड')),
                          style: const TextStyle(
                              fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF5A430F)),
                        ),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        tooltip: s.t(const L('Share', 'शेयर')),
                        icon: const Icon(Icons.ios_share, size: 20),
                        onPressed: () => _share(s, today, p.root, moodName, tone),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3E4B5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('$moodName  ·  ${p.root}',
                            style: const TextStyle(
                                fontSize: 12.5, fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(tone, style: const TextStyle(fontSize: 13.5, height: 1.4)),
                  const SizedBox(height: 6),
                  Text(
                    '${s.t(const L('Mulank', 'मूलांक'))} $m   ·   ${s.t(const L('Bhagyank', 'भाग्यांक'))} $b',
                    style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5A430F)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.t(const L('This week', 'इस हफ़्ते')),
                    style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF9C7A22)),
                  ),
                  Text(week.toString(),
                      style: const TextStyle(fontSize: 13, height: 1.4)),
                  const SizedBox(height: 6),
                  Text(
                    s.t(const L(
                        'A mood guide for planning, not a prediction of events.',
                        'योजना बनाने के लिए मूड-गाइड, घटनाओं की भविष्यवाणी नहीं।')),
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFF7A6A44)),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
