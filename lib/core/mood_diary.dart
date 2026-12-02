import 'dart:convert';

import 'cheiro_timing.dart' show TimingMood;

/// One diary day: how the person felt (1 = low ... 5 = very good) and a note.
class DiaryEntry {
  final int feel;
  final String note;
  const DiaryEntry(this.feel, this.note);
}

/// A private mood diary kept on the phone. The person writes how the day
/// felt and the app compares it with the day mood. This is for self
/// observation only; a few days prove nothing.
class MoodDiary {
  static String key(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static String encode(Map<String, DiaryEntry> m) => jsonEncode({
        for (final e in m.entries)
          e.key: {'f': e.value.feel, 'n': e.value.note}
      });

  static Map<String, DiaryEntry> decode(String? s) {
    final out = <String, DiaryEntry>{};
    if (s == null || s.isEmpty) return out;
    try {
      final j = jsonDecode(s);
      if (j is Map) {
        j.forEach((k, v) {
          if (k is String && v is Map && v['f'] is int) {
            final f = (v['f'] as int).clamp(1, 5).toInt();
            out[k] = DiaryEntry(f, v['n'] is String ? v['n'] as String : '');
          }
        });
      }
    } catch (_) {}
    return out;
  }

  /// Did the felt day sit in the range of the day mood?
  static bool matches(TimingMood mood, int feel) {
    switch (mood) {
      case TimingMood.favourable:
        return feel >= 4;
      case TimingMood.steady:
        return feel >= 3 && feel <= 4;
      case TimingMood.careful:
        return feel <= 3;
    }
  }

  /// Number of days in a row, ending today (or yesterday), with an entry.
  static int streak(Map<String, DiaryEntry> m, DateTime today) {
    var d = DateTime(today.year, today.month, today.day);
    if (!m.containsKey(key(d))) d = d.subtract(const Duration(days: 1));
    var n = 0;
    while (m.containsKey(key(d))) {
      n++;
      d = DateTime(d.year, d.month, d.day - 1);
    }
    return n;
  }
}
