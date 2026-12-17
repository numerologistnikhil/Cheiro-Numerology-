import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../core/ank_rashifal.dart';
import '../core/app_settings.dart';
import '../core/cheiro_timing.dart';
import '../core/root_profiles.dart' show L;
import '../core/user_profile.dart';
import '../core/voice_answers.dart';

/// Daily number reading: a mood guide for any day, built from the number of
/// that day and the person's own Mulank and Bhagyank.
class AnkRashifalScreen extends StatefulWidget {
  const AnkRashifalScreen({super.key});

  @override
  State<AnkRashifalScreen> createState() => _AnkRashifalScreenState();
}

class _AnkRashifalScreenState extends State<AnkRashifalScreen> {
  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  late DateTime _day;

  @override
  void initState() {
    super.initState();
    final n = DateTime.now();
    _day = DateTime(n.year, n.month, n.day);
    UserProfile.instance.ensureLoaded();
  }

  String _date(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

  bool _isToday(DateTime d) {
    final n = DateTime.now();
    return d.year == n.year && d.month == n.month && d.day == n.day;
  }

  void _move(int by) {
    final n = DateTime.now();
    final t = DateTime(n.year, n.month, n.day);
    final next = _day.add(Duration(days: by));
    if (next.difference(t).inDays.abs() > 30) return;
    setState(() => _day = next);
  }

  Future<void> _pickDob() async {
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

  Widget _block(String title, String body) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: .5,
                    color: Color(0xFF9C7A22))),
            const SizedBox(height: 3),
            Text(body, style: const TextStyle(fontSize: 14.5, height: 1.5)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final s = AppLang.of(context);
    return AnimatedBuilder(
      animation: UserProfile.instance,
      builder: (context, _) {
        final dob = UserProfile.instance.dob;
        return Scaffold(
          appBar: AppBar(title: Text(s.t(const L('Daily Ank Rashifal', 'रोज़ का अंक राशिफल')))),
          body: dob == null ? _needDob(s) : _body(s, dob),
        );
      },
    );
  }

  Widget _needDob(AppSettings s) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              s.t(const L('Pick your date of birth to see your reading for the day.',
                  'दिन का राशिफल देखने के लिए अपनी जन्म तारीख़ चुनिए।')),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: _pickDob,
              icon: const Icon(Icons.cake_outlined),
              label: Text(s.t(const L('Pick my date of birth', 'मेरी जन्म तारीख़ चुनिए'))),
            ),
          ],
        ),
      );

  Widget _body(AppSettings s, DateTime dob) {
    final m = VoiceAnswers.mulank(dob);
    final b = VoiceAnswers.bhagyank(dob);
    final p = CheiroTiming.day(dob, _day, m, b);
    final r = AnkRashifal.byRoot[p.root]!;
    final wk = AnkRashifal.weekday[_day.weekday - 1];
    final mood = s.t(CheiroTiming.moodName[p.mood]!);
    final moodLine = s.t(CheiroTiming.moodLine[p.mood]!);
    final tone = s.t(CheiroTiming.rootTone[p.root]!);
    final dayLabel = _isToday(_day)
        ? s.t(const L('Today', 'आज'))
        : s.t(const L('Selected day', 'चुना हुआ दिन'));

    String text() => '${s.t(const L('Ank Rashifal', 'अंक राशिफल'))} - ${_date(_day)}\n'
        '$mood (${p.root})\n$tone\n\n'
        '${s.t(const L('Career', 'काम'))}: ${s.t(r.career)}\n'
        '${s.t(const L('Money', 'पैसा'))}: ${s.t(r.money)}\n'
        '${s.t(const L('Love', 'रिश्ते'))}: ${s.t(r.love)}\n'
        '${s.t(const L('Health', 'सेहत'))}: ${s.t(r.health)}\n\n'
        '${s.t(const L('A mood guide, not a prediction of events. Made with Ank Dhara.', 'यह मूड-गाइड है, घटनाओं की भविष्यवाणी नहीं। अंक धारा से बना।'))}';

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Row(
          children: [
            IconButton(onPressed: () => _move(-1), icon: const Icon(Icons.chevron_left)),
            Expanded(
              child: Column(
                children: [
                  Text(dayLabel,
                      style: const TextStyle(fontSize: 12.5, color: Color(0xFF9C7A22), fontWeight: FontWeight.w700)),
                  Text(_date(_day), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
            IconButton(onPressed: () => _move(1), icon: const Icon(Icons.chevron_right)),
            IconButton(
              tooltip: s.t(const L('Share', 'शेयर')),
              onPressed: () => Share.share(text()),
              icon: const Icon(Icons.ios_share),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBF0),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE7D6A8)),
          ),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [Color(0xFFE9C46A), Color(0xFFB8860B)]),
                ),
                child: Text('${p.root}',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(mood,
                        style: const TextStyle(
                            fontSize: 19, fontWeight: FontWeight.w800, color: Color(0xFF5A430F))),
                    const SizedBox(height: 3),
                    Text(tone, style: const TextStyle(fontSize: 13.5, height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(moodLine, style: const TextStyle(fontSize: 14.5, height: 1.5)),
        const SizedBox(height: 6),
        Text(s.t(wk), style: const TextStyle(fontSize: 13.5, height: 1.5, fontStyle: FontStyle.italic)),
        const Divider(height: 26),
        _block(s.t(const L('CAREER AND WORK', 'काम और करियर')), s.t(r.career)),
        _block(s.t(const L('MONEY', 'पैसा')), s.t(r.money)),
        _block(s.t(const L('LOVE AND FAMILY', 'रिश्ते और परिवार')), s.t(r.love)),
        _block(s.t(const L('HEALTH', 'सेहत')), s.t(r.health)),
        _block(s.t(const L('DO TODAY', 'आज करें')), s.t(r.doThis)),
        _block(s.t(const L('TAKE CARE', 'ध्यान रखें')), s.t(r.avoid)),
        _block(s.t(L('FOR YOUR MULANK $m', 'आपके मूलांक $m के लिए')),
            s.t(AnkRashifal.mulankNote[m] ?? AnkRashifal.mulankNote[9]!)),
        _block(s.t(const L('THOUGHT FOR THE DAY', 'आज का विचार')),
            s.t(AnkRashifal.affirmation[p.root]!).split(': ').last),
        const Divider(height: 26),
        _block(s.t(const L('LUCKY NUMBER OF THE DAY', 'दिन का शुभ अंक')),
            '${p.root}   (${s.t(const L('your Mulank', 'आपका मूलांक'))} $m, ${s.t(const L('Bhagyank', 'भाग्यांक'))} $b)'),
        _block(s.t(const L('LUCKY COLOURS', 'शुभ रंग')), s.t(r.colour)),
        _block(s.t(const L('GOOD TIME FOR IMPORTANT WORK', 'ज़रूरी काम का अच्छा समय')), s.t(r.time)),
        const SizedBox(height: 4),
        Text(
          s.t(const L(
              'This is a mood guide worked out from the number of the day and your own numbers. It is traditional interpretation for self-reflection and planning, not a prediction that something will happen. Money, health and legal choices need proper professional advice.',
              'यह दिन के अंक और आपके अपने अंकों से बना मूड-गाइड है। यह ख़ुद को समझने और योजना बनाने की पारंपरिक व्याख्या है, यह भविष्यवाणी नहीं कि कुछ होगा। पैसे, सेहत और क़ानून के फ़ैसलों में पेशेवर सलाह ज़रूरी है।')),
          style: const TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
        ),
      ],
    );
  }
}
