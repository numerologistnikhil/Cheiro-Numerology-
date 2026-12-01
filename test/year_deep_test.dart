import 'package:flutter_test/flutter_test.dart';
import 'package:cheiro_numerology/core/year_deep.dart';

void main() {
  test('every personal year has a full deep reading in both languages', () {
    for (var py = 1; py <= 9; py++) {
      final d = YearDeep.of(py)!;
      expect(d.quarters.length, 4);
      expect(d.dos.length, 6);
      expect(d.avoids.length, 5);
      expect(d.asks.length, 4);
      for (final p in [d.story2, d.career, d.money, d.love, d.family, d.health, d.growth, ...d.quarters, ...d.dos, ...d.avoids, ...d.asks]) {
        expect(p.en.length, greaterThan(20));
        expect(p.hi.length, greaterThan(10));
        expect(p.hi == p.en, isFalse);
      }
    }
  });
}
