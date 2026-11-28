import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_settings.dart';
import '../core/app_lock.dart';
import '../core/app_sound.dart';
import '../core/app_style.dart';
import '../core/pricing.dart';
import '../core/rate_app.dart';
import '../core/root_profiles.dart' show L;
import '../core/feedback_texts.dart';
import 'extras_screens.dart';
import 'feedback_screen.dart';
import 'theme_picker.dart';
import '../core/feedback_config.dart';

const Color _gold = Color(0xFFB8860B);
const Color _cream = Color(0xFFFFFFFF);
const Color _line = Color(0x55B8860B);

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _title(String t) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
        child: Text(
          t,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
            color: _gold,
          ),
        ),
      );

  Widget _box(Widget child) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _line),
        ),
        child: child,
      );

  Widget _tile(IconData icon, String title, String sub, VoidCallback onTap) {
    return _box(
      ListTile(
        leading: Icon(icon, color: _gold),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(sub),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Future<void> _deleteAll(BuildContext context, AppSettings s) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(s.t(const L('Delete all my data?', 'मेरा सारा डेटा हटाएँ?'))),
        content: Text(s.t(const L(
            'This removes your profile, saved clients, settings and report credits from this phone. It cannot be undone.',
            'इससे आपकी प्रोफ़ाइल, सेव किए क्लाइंट, सेटिंग और रिपोर्ट क्रेडिट इस फ़ोन से हट जाएँगे। यह वापस नहीं हो सकता।'))),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(c).pop(false),
              child: Text(s.t(const L('Cancel', 'रद्द करें')))),
          TextButton(
              onPressed: () => Navigator.of(c).pop(true),
              child: Text(s.t(const L('Delete', 'हटाएँ')))),
        ],
      ),
    );
    if (ok != true) return;
    try {
      final p = await SharedPreferences.getInstance();
      await p.clear();
      await const FlutterSecureStorage().deleteAll();
    } catch (_) {}
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(s.t(const L(
            'All data deleted. Please close and open the app again.',
            'सारा डेटा हट गया। कृपया ऐप बंद करके फिर खोलें।')))));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppLang.of(context);
    final price = s.hindi
        ? '₹${Pricing.reportPriceRupees}'
        : 'Rs ${Pricing.reportPriceRupees}';

    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        title: Text(s.t(const L('Settings', 'सेटिंग्स'))),
        backgroundColor: _cream,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
        children: [
          _title(s.t(const L('LANGUAGE', 'भाषा'))),
          _box(
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final lang in AppLanguages.all)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      leading: Icon(
                        lang.code == s.code
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: _gold,
                      ),
                      title: Text(lang.native,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: lang.native == lang.english
                          ? null
                          : Text(lang.english),
                      onTap: () => s.setLanguage(lang.code),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    s.t(const L('The home screen and menus are in your language. Long texts and the PDF report are in English and Hindi for now.',
                        'होम स्क्रीन और मेनू आपकी भाषा में हैं। लंबे पाठ और PDF रिपोर्ट अभी अंग्रेज़ी और हिन्दी में हैं।')),
                    style: const TextStyle(
                        fontSize: 12.5, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.t(const L(
                      'This sets the language of the app and the default '
                          'language of your reports.',
                      'यह ऐप की भाषा और आपकी रिपोर्ट की शुरुआती भाषा तय '
                          'करता है।',
                    )),
                    style: const TextStyle(fontSize: 13, height: 1.4),
                  ),
                ],
              ),
            ),
          ),
          _title(s.t(const L('SOUND', 'आवाज़'))),
          _box(
            SwitchListTile(
              activeColor: _gold,
              title: Text(
                s.t(const L('Sounds', 'आवाज़ें')),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(s.t(const L(
                'A soft click when you tap. Turn off for silent use.',
                'टैप करने पर हल्की आवाज़। चुप रखने के लिए बंद कर दें।',
              ))),
              value: s.sound,
              onChanged: (v) {
                s.setSound(v);
                if (v) AppSound.tap();
              },
            ),
          ),
          _title(s.t(const L('PRIVACY', 'गोपनीयता'))),
          _box(
            AnimatedBuilder(
              animation: AppLock.instance,
              builder: (context, _) => SwitchListTile(
                activeColor: _gold,
                title: Text(
                  s.t(const L('App lock', 'ऐप लॉक')),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(s.t(const L(
                  'Open the app with your phone fingerprint, face or PIN. '
                      'Good for keeping client details private.',
                  'ऐप फ़ोन के फ़िंगरप्रिंट, चेहरे या PIN से खुलेगा। '
                      'क्लाइंट की जानकारी निजी रखने के लिए अच्छा है।',
                ))),
                value: AppLock.instance.enabled,
                onChanged: (v) async {
                  final ok = await AppLock.instance.setEnabled(
                    v,
                    s.t(const L('Confirm it is you', 'पुष्टि कीजिए कि यह आप हैं')),
                  );
                  if (!ok && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(s.t(const L(
                        'Could not change. Set a screen lock (PIN, pattern or fingerprint) in your phone settings first.',
                        'बदला नहीं जा सका। पहले फ़ोन की सेटिंग में स्क्रीन लॉक (PIN, पैटर्न या फ़िंगरप्रिंट) लगाइए।',
                      ))),
                    ));
                  }
                },
              ),
            ),
          ),
          _title(s.t(const L('REALITY CHECK', 'सच की जाँच'))),
          _box(
            Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                s.t(const L(
                  'Numerology gives a general mood for a year, not a promise of events. '
                      'We tested the year numbers on 134 well-documented events from the lives of 56 famous people, '
                      'and the matches were no better than chance. Use Ank Dhara as a gentle planning guide. '
                      'To test it yourself, make a report for your past years with the age option and compare it with your memory.',
                  'अंक शास्त्र किसी साल का आम मूड बताता है, घटनाओं का वादा नहीं। '
                      'हमने 56 मशहूर लोगों की 134 पक्के रिकॉर्ड वाली घटनाओं पर साल के अंकों को परखा, '
                      'और मेल संयोग से बेहतर नहीं निकला। अंक धारा को हल्की योजना-गाइड की तरह इस्तेमाल कीजिए। '
                      'ख़ुद जाँचने के लिए उम्र वाले विकल्प से अपने बीते सालों की रिपोर्ट बनाइए और अपनी याद से मिलाइए।',
                )),
                style: const TextStyle(fontSize: 13, height: 1.45),
              ),
            ),
          ),
          _title(s.t(const L('NUMEROLOGY STYLE', 'अंकशास्त्र की पद्धति'))),
          _box(
            AnimatedBuilder(
              animation: AppStyle.instance,
              builder: (context, _) => Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final v in NumerologyStyle.values)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        leading: Icon(
                          v == AppStyle.instance.style
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: _gold,
                        ),
                        title: Text(s.t(StyleTexts.names[v]!),
                            style: const TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(s.t(StyleTexts.notes[v]!)),
                        onTap: () => AppStyle.instance.setStyle(v),
                      ),
                    Text(s.t(StyleTexts.intro), style: const TextStyle(fontSize: 12.5)),
                  ],
                ),
              ),
            ),
          ),
          _title(s.t(const L('COLOUR THEME', 'ऐप का रंग'))),
          const ThemePicker(),
          _title(s.t(const L('YOUR PLAN', 'आपका प्लान'))),
          _box(
            Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                s.hindi
                    ? 'ऐप की सभी सुविधाएँ मुफ़्त हैं। पहली विस्तृत रिपोर्ट मुफ़्त '
                        'है। उसके बाद हर रिपोर्ट $price की है, जिसमें डाउनलोड, '
                        'प्रिंट और शेयर शामिल हैं। भुगतान अभी इस टेस्ट वर्ज़न में '
                        'जुड़ा नहीं है।'
                    : 'All app features are free. Your first detailed report is '
                        'free. After that each report is $price, with download, '
                        'print and share included. Payment is not connected in '
                        'this test version yet.',
                style: const TextStyle(fontSize: 14, height: 1.5),
              ),
            ),
          ),
          _title(s.t(const L('MORE', 'और'))),
          if (FeedbackConfig.connected) ...[
            _tile(
              Icons.lightbulb_outline,
              s.t(FeedbackTexts.title),
              s.t(FeedbackTexts.subtitle),
              () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FeedbackScreen()),
              ),
            ),
            const SizedBox(height: 10),
          ],
          _tile(Icons.star_outline, s.t(RateApp.button), s.t(RateApp.sub),
              RateApp.open),
          const SizedBox(height: 10),
          _tile(
            Icons.card_giftcard,
            s.t(const L('Invite a friend', 'दोस्त को बुलाइए')),
            s.t(const L('Share your referral code', 'अपना रेफ़रल कोड भेजिए')),
            () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ReferralScreen()),
            ),
          ),
          const SizedBox(height: 10),
          _tile(
            Icons.workspace_premium_outlined,
            'Ank Dhara Pro',
            s.t(const L('Yearly plan for numerologists',
                'अंक-ज्योतिषियों के लिए सालाना प्लान')),
            () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProPlanScreen()),
            ),
          ),
          const SizedBox(height: 10),
          _tile(
            Icons.share_outlined,
            s.t(const L('Share this app', 'यह ऐप शेयर करें')),
            s.t(const L('Send it to family and friends',
                'परिवार और दोस्तों को भेजिए')),
            () => Share.share(s.t(const L(
              'Try Ank Dhara, a simple numerology app in English and Hindi.',
              'अंक धारा आज़माइए, हिन्दी और अंग्रेज़ी में एक आसान अंक-ज्योतिष ऐप।',
            ))),
          ),
          _title(s.t(const L('PRIVACY AND LEGAL', 'गोपनीयता और कानूनी'))),
          _tile(
            Icons.delete_outline,
            s.t(const L('Delete all my data', 'मेरा सारा डेटा हटाएँ')),
            s.t(const L('Removes everything saved on this phone',
                'इस फ़ोन पर सेव सब कुछ हटाता है')),
            () => _deleteAll(context, s),
          ),
          const SizedBox(height: 10),
          _tile(
            Icons.description_outlined,
            s.t(const L('Open-source licences', 'ओपन-सोर्स लाइसेंस')),
            s.t(const L('Libraries used in this app',
                'इस ऐप में इस्तेमाल हुई लाइब्रेरी')),
            () => showLicensePage(
                context: context, applicationName: 'Ank Dhara'),
          ),
          _title(s.t(const L('ABOUT', 'जानकारी'))),
          _box(
            Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                s.t(const L(
                  'Ank Dhara 1.0.0\n\n'
                      'Your profiles, reports and vault stay on this phone.\n\n'
                      'Numerology is a traditional system for reflection. It '
                      'does not guarantee results and is not medical, legal '
                      'or financial advice.',
                  'अंक धारा 1.0.0\n\n'
                      'आपकी प्रोफ़ाइल, रिपोर्ट और वॉल्ट इसी फ़ोन में रहते हैं।\n\n'
                      'अंक-ज्योतिष सोच-विचार के लिए एक पारंपरिक पद्धति है। यह '
                      'नतीजों की गारंटी नहीं देता और चिकित्सा, कानूनी या वित्तीय '
                      'सलाह नहीं है।',
                )),
                style: const TextStyle(fontSize: 14, height: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
