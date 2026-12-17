import 'package:flutter_test/flutter_test.dart';
import 'package:cheiro_numerology/core/ank_rashifal.dart';

void main() {
  test('every day number has a full reading in English and Hindi', () {
    for (var r = 1; r <= 9; r++) {
      final d = AnkRashifal.byRoot[r]!;
      for (final t in [d.career, d.money, d.love, d.health, d.doThis, d.avoid, d.colour, d.time]) {
        expect(t.en.length, greaterThan(5));
        expect(t.hi.length, greaterThan(3));
        expect(t.hi == t.en, isFalse);
      }
    }
    expect(AnkRashifal.weekday.length, 7);
    for (var r = 1; r <= 9; r++) {
      expect(AnkRashifal.mulankNote[r]!.hi.isNotEmpty, isTrue);
      expect(AnkRashifal.affirmation[r]!.en.isNotEmpty, isTrue);
    }
  });
}
