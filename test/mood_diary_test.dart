import 'package:flutter_test/flutter_test.dart';
import 'package:cheiro_numerology/core/cheiro_timing.dart';
import 'package:cheiro_numerology/core/mood_diary.dart';

void main() {
  test('diary saves and loads, bad data is ignored', () {
    final m = {
      '2026-12-02': const DiaryEntry(4, 'calm day'),
      '2026-12-01': const DiaryEntry(2, ''),
    };
    final back = MoodDiary.decode(MoodDiary.encode(m));
    expect(back['2026-12-02']!.feel, 4);
    expect(back['2026-12-02']!.note, 'calm day');
    expect(back.length, 2);
    expect(MoodDiary.decode('not json').isEmpty, isTrue);
    expect(MoodDiary.decode(null).isEmpty, isTrue);
    expect(MoodDiary.decode('{"2026-01-01":{"f":99}}')['2026-01-01']!.feel, 5);
  });

  test('matching and streak', () {
    expect(MoodDiary.matches(TimingMood.favourable, 5), isTrue);
    expect(MoodDiary.matches(TimingMood.favourable, 2), isFalse);
    expect(MoodDiary.matches(TimingMood.careful, 2), isTrue);
    expect(MoodDiary.matches(TimingMood.steady, 3), isTrue);
    final today = DateTime(2026, 12, 2);
    final m = {
      '2026-12-02': const DiaryEntry(3, ''),
      '2026-12-01': const DiaryEntry(3, ''),
      '2026-11-30': const DiaryEntry(3, ''),
      '2026-11-28': const DiaryEntry(3, ''),
    };
    expect(MoodDiary.streak(m, today), 3);
    expect(MoodDiary.streak({}, today), 0);
    expect(MoodDiary.key(DateTime(2026, 1, 5)), '2026-01-05');
  });
}
