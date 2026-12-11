import 'package:flutter_test/flutter_test.dart';

import '../lib/core/report_lang.dart';
import '../lib/core/report_lang_es.dart';
import '../lib/core/report_options.dart';
import '../lib/core/report_pages.dart';
import '../lib/core/story_report.dart';
import '../lib/core/year_deep.dart';

void main() {
  test('every row has one non-empty text for each language', () {
    for (final e in ReportLang.table.entries) {
      expect(e.value.length, ReportLang.codes.length, reason: e.key);
      for (final t in e.value) {
        expect(t.trim().isNotEmpty, true, reason: e.key);
        // Only letters the PDF standard font can print.
        for (final c in t.runes) {
          expect(c <= 0xFF, true, reason: '$t has a letter the PDF cannot print');
        }
      }
    }
  });

  test('pick translates, falls back to English and resets', () {
    ReportLang.code = 'es';
    expect(ReportPages.coverKicker.t(false), 'INFORME PERSONAL DE NUMEROLOGÍA');
    expect(ReportLang.pick('no such text'), 'no such text');
    expect(ReportPages.coverKicker.t(true), ReportPages.coverKicker.hi);
    ReportLang.code = 'en';
    expect(ReportPages.coverKicker.t(false), 'PERSONAL NUMEROLOGY REPORT');
  });

  test('a Spanish, French, Portuguese, German and Indonesian report builds', () async {
    for (final c in ReportLang.codes) {
      final doc = await StoryReport.build(
        name: 'Annu Test',
        dob: DateTime(1988, 4, 6),
        options: ReportOptions(lang: c, years: 1),
      );
      final bytes = await doc.save();
      expect(String.fromCharCodes(bytes.sublist(0, 4)), '%PDF', reason: c);
      expect(ReportLang.code, 'en', reason: 'code must go back to en');
    }
  });

  test('Spanish long texts only use letters the PDF can print', () {
    expect(ReportLangEs.table.length > 900, true);
    for (final e in ReportLangEs.table.entries) {
      expect(e.value.trim().isNotEmpty, true, reason: e.key);
      for (final c in e.value.runes) {
        expect(c <= 0xFF, true, reason: e.value);
      }
    }
    ReportLang.code = 'es';
    expect(ReportLang.pick('The Leader'), 'El Líder');
    ReportLang.code = 'en';
  });

  test('options remember the language', () {
    final r = ReportOptions.fromJson(const ReportOptions(lang: 'fr').toJson());
    expect(r.lang, 'fr');
    expect(r.code, 'fr');
    expect(const ReportOptions(hindi: true).code, 'hi');
    expect(const ReportOptions().code, 'en');
  });

  test('yearly deep texts have a Spanish version for every year', () {
    ReportLang.code = 'es';
    for (var py = 1; py <= 9; py++) {
      final d = YearDeep.of(py)!;
      for (final p in [d.story2, d.career, d.money, d.love, d.family, d.health, d.growth, ...d.quarters, ...d.dos, ...d.avoids, ...d.asks]) {
        expect(ReportLang.pick(p.en) == p.en, isFalse, reason: p.en);
      }
    }
    expect(ReportLang.pick(YearDeep.asksLabel.en), 'Pregúntate');
    ReportLang.code = 'en';
  });
}
