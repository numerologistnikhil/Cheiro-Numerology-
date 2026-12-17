import '../core/app_style.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../core/app_settings.dart';
import '../core/root_profiles.dart' show L;
import '../core/streaks.dart';
import '../core/user_profile.dart';
import 'ai_numerologist_screen.dart';
import 'angel_numbers_screen.dart';
import 'badges_screen.dart';
import 'baby_names_screen.dart';
import 'business_screen.dart';
import 'client_vault_screen.dart';
import 'compatibility_screen.dart';
import 'daily_lucky_screen.dart';
import '../core/mandala.dart';
import 'ank_rashifal_screen.dart';
import 'mood_diary_screen.dart';
import 'date_selection_screen.dart';
import 'extras_screens.dart';
import 'home_screen.dart';
import 'learn_screen.dart';
import 'profile_screen.dart';
import 'lo_shu_screen.dart';
import 'gemstone_screen.dart';
import 'name_correction_screen.dart';
import 'number_check_screens.dart';
import 'predictions_screen.dart';
import 'profession_screen.dart';
import 'remedies_screen.dart';
import 'rudraksha_screen.dart';
import 'western_screen.dart';
import 'health_screen.dart';
import 'famous_screen.dart';
import 'cheiro_timing_screen.dart';
import 'voice_assistant_screen.dart';
import 'signature_screen.dart';
import 'today_mood_card.dart';
import 'report_builder_screen.dart';
import 'settings_screen.dart';
import 'self_test_screen.dart';
import '../core/build_flags.dart';

/// Ank Dhara home. Four numbered steps, one language at a time
/// (English or Hindi, chosen in the three-dot menu).
class PremiumHome extends StatefulWidget {
  final void Function(String key)? onOpen;
  const PremiumHome({super.key, this.onOpen});

  @override
  State<PremiumHome> createState() => _PremiumHomeState();
}

class _Gold {
  static const cream = Color(0xFFFFFFFF);
  static const pearl = Color(0xFFFFFFFF);
  static const gold = Color(0xFFC9A24A);
  static const goldDark = Color(0xFF8A6A1F);
  static const goldLight = Color(0xFFF3DFA2);
  static const ink = Color(0xFF3A2E14);
  static const soft = Color(0xFF7A6A48);
}

class _F {
  final String key;
  final L label;
  final L sub;
  final IconData icon;
  const _F(this.key, this.label, this.sub, this.icon);
}

class _Step {
  final L title;
  final L sub;
  final List<_F> items;
  const _Step(this.title, this.sub, this.items);
}


const _extra = <_F>[
  _F('mynumbers', L('My Numbers', 'मेरे अंक'),
      L('Birth and destiny number', 'मूलांक और भाग्यांक'), Icons.auto_awesome),
  _F('reports', L('PDF Report', 'PDF रिपोर्ट'),
      L('Download, print, share', 'डाउनलोड, प्रिंट, शेयर'), Icons.picture_as_pdf_outlined),
  _F('vault', L('Client Vault', 'ग्राहक वॉल्ट'),
      L('Private and safe', 'निजी और सुरक्षित'), Icons.lock_outline),
];

const _steps = <_Step>[
  _Step(
    L('Know your numbers', 'अपने अंक जानिए'),
    L('Birth date, name, phone, vehicle and more.',
        'जन्म तिथि, नाम, फ़ोन, वाहन और बहुत कुछ।'),
    [
      _F('name', L('Name', 'नाम'),
          L('Check and correct', 'जाँचिए और सुधारिए'), Icons.spellcheck),
      _F('mobile', L('Mobile', 'मोबाइल'),
          L('Is it lucky?', 'क्या शुभ है?'), Icons.phone_android),
      _F('vehicle', L('Vehicle', 'वाहन'),
          L('Check a number', 'नंबर जाँचिए'), Icons.directions_car_outlined),
      _F('business', L('Business', 'व्यापार'),
          L('Name and number', 'नाम और अंक'), Icons.storefront_outlined),
      _F('compatibility', L('Match', 'मिलान'),
          L('Two people', 'दो लोगों का मेल'), Icons.favorite_border),
      _F('loshu', L('Lo Shu Grid', 'लो शू ग्रिड'),
          L('Strong, missing', 'मज़बूत, कमज़ोर'), Icons.grid_view),
      _F('western', L('Western Chart', 'पश्चिमी चार्ट'),
          L('Life Path, Soul Urge', 'लाइफ पाथ, सोल अर्ज'), Icons.public),
    ],
  ),
  _Step(
    L('Look at your future', 'अपना भविष्य देखिए'),
    L('Your years, months and good dates.',
        'आपके साल, महीने और शुभ तारीख़ें।'),
    [
      _F('predictions', L('Years and Months', 'साल और महीने'),
          L('10 years and more', '10 साल या ज़्यादा'), Icons.calendar_month),
      _F('timing', L('Cheiro Timing', 'कीरो टाइमिंग'),
          L('Year, month, day', 'वर्ष, महीना, दिन'), Icons.schedule),
      _F('rashifal', L('Daily Ank Rashifal', 'रोज़ का अंक राशिफल'),
          L('Work, money, love, health', 'काम, पैसा, रिश्ते, सेहत'), Icons.auto_awesome),
      _F('daily', L('Today', 'आज का दिन'),
          L('Lucky number, colour', 'शुभ अंक, रंग'), Icons.wb_sunny_outlined),
      _F('diary', L('Mood Diary', 'मूड डायरी'),
          L('Note how you feel', 'रोज़ का हाल लिखिए'), Icons.edit_note),
      _F('dates', L('Good Dates', 'शुभ तारीख़ें'),
          L('Pick a lucky day', 'शुभ दिन चुनिए'), Icons.event_available_outlined),
      _F('baby', L('Baby Names', 'बच्चे का नाम'),
          L('Lucky names', 'शुभ नाम'), Icons.child_care),
    ],
  ),
  _Step(
    L('Guidance for life', 'जीवन के लिए मार्गदर्शन'),
    L('Stones, beads, career, health and easy remedies.',
        'रत्न, रुद्राक्ष, करियर, सेहत और आसान उपाय।'),
    [
      _F('gems', L('Gemstones', 'रत्न'),
          L('Stone, finger, weight', 'रत्न, उँगली, वज़न'), Icons.diamond),
      _F('rudraksha', L('Rudraksha', 'रुद्राक्ष'),
          L('Which bead to wear', 'कौन सा मनका'), Icons.blur_circular),
      _F('profession', L('Career', 'करियर'),
          L('Work and business', 'काम और व्यापार'), Icons.work_outline),
      _F('health', L('Health Care', 'स्वास्थ्य'),
          L('Care and precautions', 'देखभाल, सावधानी'), Icons.health_and_safety_outlined),
      _F('remedies', L('Colours and Habits', 'रंग और आदतें'),
          L('Easy daily remedies', 'आसान रोज़ के उपाय'), Icons.palette_outlined),
      _F('signature', L('Signature', 'हस्ताक्षर'),
          L('Upload and analyse', 'डालकर विश्लेषण'), Icons.draw_outlined),
    ],
  ),
  _Step(
    L('Explore and learn', 'जानिए और सीखिए'),
    L('Famous people, lessons and questions.',
        'मशहूर हस्तियाँ, पाठ और सवाल।'),
    [
      _F('famous', L('Famous People', 'मशहूर हस्तियाँ'),
          L('100 free samples', '100 मुफ़्त सैंपल'), Icons.groups_outlined),
      _F('learn', L('Learn and Quiz', 'सीखिए और क्विज़'),
          L('Understand numbers', 'अंकों को समझिए'), Icons.school_outlined),
      _F('angel', L('Angel Numbers', 'एंजल नंबर'),
          L('Repeating numbers', 'दोहराए अंक'), Icons.stars_outlined),
      _F('ask', L('Ask', 'पूछिए'),
          L('Ask about numbers', 'अंकों पर सवाल'), Icons.chat_bubble_outline),
      _F('talk', L('Talk', 'बोलिए'),
          L('Ask by voice', 'बोलकर पूछिए'), Icons.mic_none),
    ],
  ),
];

class _PremiumHomeState extends State<PremiumHome> {
  StreakInfo? _streak;

  @override
  void initState() {
    super.initState();
    unawaited(Streaks.touch().then((v) {
      if (mounted) setState(() => _streak = v);
    }));
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _go(Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  void _open(String key) {
    widget.onOpen?.call(key);
    if (key != 'settings' && key != 'badges') {
      unawaited(Streaks.visit(key));
    }
    switch (key) {
      case 'mynumbers':
        _go(const HomeScreen());
        break;
      case 'name':
        _go(const NameCorrectionScreen());
        break;
      case 'mobile':
        _go(const MobileNumberScreen());
        break;
      case 'vehicle':
        _go(const VehicleNumberScreen());
        break;
      case 'gems':
        _go(const GemstoneScreen());
        break;
      case 'rudraksha':
        _go(const RudrakshaScreen());
        break;
      case 'signature':
        _go(const SignatureScreen());
        break;
      case 'timing':
        _go(const CheiroTimingScreen());
        break;
      case 'famous':
        _go(const FamousScreen());
        break;
      case 'health':
        _go(const HealthScreen());
        break;
      case 'western':
        _go(const WesternScreen());
        break;
      case 'business':
        _go(const BusinessScreen());
        break;
      case 'compatibility':
        _go(const CompatibilityScreen());
        break;
      case 'predictions':
        _go(const PredictionsScreen());
        break;
      case 'rashifal':
        _go(const AnkRashifalScreen());
        break;
      case 'daily':
        _go(const DailyLuckyScreen());
        break;
      case 'diary':
        _go(const MoodDiaryScreen());
        break;
      case 'dates':
        _go(const DateSelectionScreen());
        break;
      case 'baby':
        _go(const BabyNamesScreen());
        break;
      case 'remedies':
        _go(const RemediesScreen());
        break;
      case 'profession':
        _go(const ProfessionScreen());
        break;
      case 'learn':
        _go(const LearnScreen());
        break;
      case 'ask':
        _go(const AiNumerologistScreen());
        break;
      case 'talk':
        _go(const VoiceAssistantScreen());
        break;
      case 'angel':
        _go(const AngelNumbersScreen());
        break;
      case 'reports':
        _go(const ReportBuilderScreen());
        break;
      case 'vault':
        _go(const ClientVaultScreen());
        break;
      case 'referral':
      case 'pro':
        _go(extraPage(key));
        break;
      case 'loshu':
        _go(const LoShuScreen());
        break;
      case 'badges':
        _go(const BadgesScreen());
        break;
      case 'settings':
        _go(const SettingsScreen());
        break;
      case 'selftest':
        if (BuildFlags.testTools) _go(const SelfTestScreen());
        break;
    }
  }

  Future<void> _search() async {
    final s = AppLang.of(context);
    final key = await showSearch<String?>(
      context: context,
      delegate: _FeatureSearch(s),
    );
    if (key != null) _open(key);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppLang.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFFFFFCF5),
      body: SafeArea(
        child: Column(
          children: [
            _header(s),
            Expanded(
              child: Stack(children: [
                ListView(
                  padding: const EdgeInsets.only(top: 4, bottom: 28),
                  children: [
                    AnimatedBuilder(
                      animation: UserProfile.instance,
                      builder: (context, _) => UserProfile.instance.dob == null
                          ? const SizedBox.shrink()
                          : const ProfileStrip(),
                    ),
                    const TodayMoodCard(),
                    _hero(s),
                    for (var i = 0; i < _steps.length; i++) _stepBlock(s, i),
                    _inviteStrip(s),
                  ],
                ),
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: SizedBox(
                      height: 10,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0xFFFFFCF5), Color(0x00FFFCF5)],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _bottomNav(s),
    );
  }

  Widget _brandMark() {
    return Image.asset(
      'assets/images/ankdhara_logo.png',
      height: 34,
      width: 34,
      errorBuilder: (context, error, stack) =>
          const Icon(Icons.auto_awesome, color: _Gold.gold, size: 30),
    );
  }

  Widget _header(AppSettings s) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFF3CF), Color(0xFFFFFCF5)],
        ),
      ),
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.fromLTRB(16, 8, 4, 14),
      child: Stack(children: [
        const Positioned(
          right: -46,
          top: -52,
          child: IgnorePointer(
              child: MandalaBackdrop(size: 190, opacity: 0.15)),
        ),
        Column(
        children: [
          Row(
            children: [
              _brandMark(),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.hindi ? 'अंक धारा' : 'Ank Dhara',
                        style: const TextStyle(
                            fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                            color: _Gold.goldDark)),
                    Text(
                        s.t(const L('Numerology, the Cheiro way',
                            'कीरो पद्धति का अंक-ज्योतिष')),
                        style: const TextStyle(fontSize: 11.5, color: _Gold.soft)),
                  ],
                ),
              ),
              _menu(s),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _search,
              child: Container(
                height: 42,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(21),
                  border: Border.all(color: _Gold.goldLight, width: 1.2),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x14000000), blurRadius: 6, offset: Offset(0, 1)),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: _Gold.goldDark),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.t(const L('Search a feature', 'सुविधा खोजिए')),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: _Gold.soft, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      ]),
    );
  }

  Widget _menu(AppSettings s) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert, color: _Gold.ink, size: 26),
      onSelected: (v) {
        if (v == 'english') {
          s.setHindi(false);
        } else if (v == 'hindi') {
          s.setHindi(true);
        } else if (v == 'share') {
          Share.share(s.t(const L(
            'Try Ank Dhara, a simple numerology app in English and Hindi.',
            'अंक धारा आज़माइए, हिन्दी और अंग्रेज़ी में एक आसान अंक-ज्योतिष ऐप।',
          )));
        } else {
          _open(v);
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'settings',
          child: ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: Text(s.t(const L('Settings', 'सेटिंग्स'))),
          ),
        ),
        PopupMenuItem(
          value: 'referral',
          child: ListTile(
            leading: const Icon(Icons.card_giftcard),
            title: Text(s.t(const L('Invite a friend', 'दोस्त को बुलाइए'))),
          ),
        ),
        const PopupMenuItem(
          value: 'pro',
          child: ListTile(
            leading: Icon(Icons.workspace_premium_outlined),
            title: Text('Ank Dhara Pro'),
          ),
        ),
        if (BuildFlags.testTools)
          const PopupMenuItem(
            value: 'selftest',
            child: ListTile(
              leading: Icon(Icons.fact_check_outlined),
              title: Text('Test'),
            ),
          ),
        PopupMenuItem(
          value: 'share',
          child: ListTile(
            leading: const Icon(Icons.share_outlined),
            title: Text(s.t(const L('Share this app', 'यह ऐप शेयर करें'))),
          ),
        ),
      ],
    );
  }

  /// Slim card at the top: the PDF report is the main product.
  Widget _hero(AppSettings s) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 10, 12, 0),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5A430F), Color(0xFF9C7A22), Color(0xFFC9A24A)],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x26000000), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Stack(children: [
        const Positioned(
          right: -34,
          top: -40,
          child: IgnorePointer(
              child: MandalaBackdrop(
                  size: 140, color: Colors.white, opacity: 0.22)),
        ),
        Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => _open('reports'),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
            child: Row(
              children: [
                const Icon(Icons.picture_as_pdf_outlined, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.t(const L('Your PDF report', 'आपकी PDF रिपोर्ट')),
                        style: const TextStyle(
                            fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
                            color: Colors.white,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800),
                      ),
                      Text(
                        s.t(const L('Years, gemstone, rudraksha, career, health',
                            'साल, रत्न, रुद्राक्ष, करियर, सेहत')),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Color(0xE6FFFFFF), fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    s.t(const L('Create', 'बनाइए')),
                    style: const TextStyle(
                        color: _Gold.goldDark, fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      ]),
    );
  }

  Widget _stepBlock(AppSettings s, int index) {
    final step = _steps[index];
    final items = [
      for (final it in step.items)
        if (AppStyle.instance.showsTile(it.key)) it,
    ];
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 18, 12, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFE9C766), Color(0xFF9C7A22)],
                    ),
                    boxShadow: [
                      BoxShadow(
                          color: Color(0x33C9A24A),
                          blurRadius: 6,
                          offset: Offset(0, 2)),
                    ],
                  ),
                  child: Text('${index + 1}',
                      style: const TextStyle(
                          fontFamily: 'Crimson',
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: Colors.white)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.t(step.title),
                          style: const TextStyle(
                              fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: _Gold.ink)),
                      Text(s.t(step.sub),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12, color: _Gold.soft)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Keep the cards tidy even when the phone uses a very large font.
          MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.0,
            child: _featureGrid(s, items),
          ),
        ],
      ),
    );
  }

  /// Rows of three tiles; a last row with one or two tiles is shown as wide
  /// tiles so no tile is left alone with an empty gap beside it.
  Widget _featureGrid(AppSettings s, List<_F> items) {
    final rows = <Widget>[];
    var i = 0;
    while (i < items.length) {
      final left = items.length - i;
      final int take;
      if (left >= 5 || left == 3) {
        take = 3;
      } else if (left == 4 || left == 2) {
        take = 2;
      } else {
        take = 1;
      }
      final wide = take < 3;
      rows.add(Row(
        children: [
          for (var j = 0; j < take; j++) ...[
            if (j > 0) const SizedBox(width: 10),
            Expanded(
              child: SizedBox(
                height: wide ? 72 : 138,
                child: _featureCard(s, items[i + j], wide: wide),
              ),
            ),
          ],
        ],
      ));
      i += take;
      if (i < items.length) rows.add(const SizedBox(height: 10));
    }
    return Column(children: rows);
  }

  Widget _featureCard(AppSettings s, _F it, {bool wide = false}) {
    final icon = Container(
      width: wide ? 40 : 46,
      height: wide ? 40 : 46,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(wide ? 13 : 15),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFF3CF), Color(0xFFE9C766)],
        ),
      ),
      child: Icon(it.icon, color: _Gold.goldDark, size: wide ? 22 : 24),
    );
    final label = Text(
      s.t(it.label),
      maxLines: 2,
      textAlign: wide ? TextAlign.start : TextAlign.center,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
          color: _Gold.ink,
          fontWeight: FontWeight.w700,
          fontSize: 12.5,
          height: 1.15),
    );
    final sub = Text(
      s.t(it.sub),
      maxLines: wide ? 1 : 2,
      textAlign: wide ? TextAlign.start : TextAlign.center,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(color: _Gold.soft, fontSize: 10.5, height: 1.2),
    );
    return Material(
      color: Colors.white,
      elevation: 2,
      shadowColor: const Color(0x33C9A24A),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => _open(it.key),
        child: Container(
          padding: wide
              ? const EdgeInsets.fromLTRB(10, 8, 8, 8)
              : const EdgeInsets.fromLTRB(8, 14, 8, 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _Gold.goldLight, width: 1),
          ),
          child: wide
              ? Row(
                  children: [
                    icon,
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [label, const SizedBox(height: 2), sub],
                      ),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    icon,
                    const SizedBox(height: 8),
                    label,
                    const SizedBox(height: 2),
                    sub,
                  ],
                ),
        ),
      ),
    );
  }

  Widget _inviteStrip(AppSettings s) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _Gold.pearl,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _Gold.goldLight),
      ),
      child: Row(
        children: [
          const Icon(Icons.card_giftcard, color: _Gold.gold, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              s.t(const L('Invite a friend and share your code.',
                  'दोस्त को बुलाइए और अपना कोड बाँटिए।')),
              style: const TextStyle(
                  color: _Gold.ink, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
          TextButton(
            onPressed: () => _open('referral'),
            child: Text(s.t(const L('Invite', 'बुलाइए')),
                style: const TextStyle(
                    color: _Gold.goldDark, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }

  Widget _bottomNav(AppSettings s) {
    const keys = ['home', 'mynumbers', 'reports', 'learn', 'vault'];
    return Container(
      decoration: const BoxDecoration(
        color: _Gold.pearl,
        border: Border(top: BorderSide(color: _Gold.goldLight)),
      ),
      child: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: _Gold.pearl,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: _Gold.goldDark,
        unselectedItemColor: _Gold.soft,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        onTap: (i) {
          if (i != 0) _open(keys[i]);
        },
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              label: s.t(const L('Home', 'होम'))),
          BottomNavigationBarItem(
              icon: const Icon(Icons.auto_awesome),
              label: s.t(const L('My Numbers', 'मेरे अंक'))),
          BottomNavigationBarItem(
              icon: const Icon(Icons.picture_as_pdf_outlined),
              label: s.t(const L('Reports', 'रिपोर्ट'))),
          BottomNavigationBarItem(
              icon: const Icon(Icons.school_outlined),
              label: s.t(const L('Learn', 'सीखें'))),
          BottomNavigationBarItem(
              icon: const Icon(Icons.lock_outline),
              label: s.t(const L('Vault', 'वॉल्ट'))),
        ],
      ),
    );
  }
}

class _FeatureSearch extends SearchDelegate<String?> {
  _FeatureSearch(this.s);
  final AppSettings s;

  @override
  String get searchFieldLabel => s.t(const L('Search a feature', 'सुविधा खोजिए'));

  List<_F> _matches() {
    final q = query.trim().toLowerCase();
    final all = [for (final st in _steps) ...st.items, ..._extra];
    if (q.isEmpty) return all;
    return all.where((f) {
      return f.label.en.toLowerCase().contains(q) ||
          f.label.hi.contains(q) ||
          f.sub.en.toLowerCase().contains(q) ||
          f.sub.hi.contains(q);
    }).toList();
  }

  Widget _list(BuildContext context) {
    final list = _matches();
    if (list.isEmpty) {
      return Center(
        child: Text(s.t(const L('Nothing found', 'कुछ नहीं मिला'))),
      );
    }
    return ListView(
      children: [
        for (final f in list)
          ListTile(
            leading: Icon(f.icon, color: _Gold.gold),
            title: Text(s.t(f.label)),
            subtitle: Text(s.t(f.sub)),
            onTap: () => close(context, f.key),
          ),
      ],
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) => [
        if (query.isNotEmpty)
          IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
      ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => close(context, null),
      );

  @override
  Widget buildResults(BuildContext context) => _list(context);

  @override
  Widget buildSuggestions(BuildContext context) => _list(context);
}
