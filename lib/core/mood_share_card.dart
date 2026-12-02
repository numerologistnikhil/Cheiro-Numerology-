import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Draws a picture of "today's mood" that can be shared on WhatsApp or
/// Instagram. Everything is drawn on one large canvas (1080 x 1350), the same
/// safe way the PDF text pictures are made.
class MoodShareCard {
  MoodShareCard._();

  static const double w = 1080;
  static const double h = 1350;
  static const Color _gold = Color(0xFFB8892B);
  static const Color _ink = Color(0xFF4A3608);
  static const Color _white = Color(0xFFFFFFFF);

  static double _text(
    ui.Canvas c,
    String s,
    double y,
    double size,
    Color color, {
    FontWeight weight = FontWeight.w400,
    bool hindi = false,
    double maxW = 880,
    double height = 1.3,
    double spacing = 0,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: s,
        style: TextStyle(
          fontSize: size,
          color: color,
          fontWeight: weight,
          height: height,
          letterSpacing: spacing,
          fontFamily: hindi ? 'NotoDeva' : null,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
      maxLines: 8,
      ellipsis: '...',
    )..layout(minWidth: maxW, maxWidth: maxW);
    tp.paint(c, Offset((w - maxW) / 2, y));
    final end = y + tp.height;
    tp.dispose();
    return end;
  }

  static Future<ui.Image> _drawOnce({
    required String title,
    required String date,
    required int root,
    required String mood,
    required String tone,
    required String footer,
    required bool hindi,
  }) async {
    final rec = ui.PictureRecorder();
    final c = ui.Canvas(rec, const ui.Rect.fromLTWH(0, 0, w, h));
    c.drawRect(
      const ui.Rect.fromLTWH(0, 0, w, h),
      ui.Paint()
        ..shader = ui.Gradient.linear(
          const Offset(0, 0),
          const Offset(w, h),
          const [Color(0xFFFFFDF6), Color(0xFFF5E4B0)],
        ),
    );
    c.drawRRect(
      RRect.fromRectAndRadius(
          const ui.Rect.fromLTWH(34, 34, w - 68, h - 68), const Radius.circular(44)),
      ui.Paint()
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 7
        ..color = _gold,
    );
    c.drawRRect(
      RRect.fromRectAndRadius(
          const ui.Rect.fromLTWH(56, 56, w - 112, h - 112), const Radius.circular(32)),
      ui.Paint()
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = const Color(0xFFE2C77A),
    );

    _text(c, 'ANK DHARA', 110, 44, _gold,
        weight: FontWeight.w800, spacing: 10, height: 1.2);
    _text(c, title, 200, 70, _ink,
        weight: FontWeight.w800, hindi: hindi, height: 1.2);
    _text(c, date, 295, 40, const Color(0xFF7A6A44), hindi: hindi);

    const cx = w / 2;
    const cy = 560.0;
    c.drawCircle(
      const Offset(cx, cy),
      185,
      ui.Paint()
        ..shader = ui.Gradient.radial(
          const Offset(cx - 40, cy - 50),
          260,
          const [Color(0xFFF3D27A), Color(0xFFB8892B)],
        ),
    );
    c.drawCircle(
      const Offset(cx, cy),
      185,
      ui.Paint()
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = const Color(0xFF8A6417),
    );
    _text(c, '$root', cy - 105, 210, _white,
        weight: FontWeight.w800, height: 1.0);

    _text(c, mood, 800, 64, _ink,
        weight: FontWeight.w800, hindi: hindi, height: 1.2);
    _text(c, tone, 900, 40, const Color(0xFF5E4A1B),
        hindi: hindi, height: 1.4, maxW: 840);
    _text(c, footer, h - 170, 30, const Color(0xFF8A7A52),
        hindi: hindi, height: 1.35, maxW: 860);

    final pic = rec.endRecording();
    final img = await pic.toImage(w.toInt(), h.toInt());
    pic.dispose();
    return img;
  }

  /// PNG bytes of the card. It is drawn again until two draws are identical,
  /// because some phones can return stale pixels on the first draw.
  static Future<Uint8List?> png({
    required String title,
    required String date,
    required int root,
    required String mood,
    required String tone,
    required String footer,
    required bool hindi,
  }) async {
    Uint8List? last;
    for (var i = 0; i < 4; i++) {
      final img = await _drawOnce(
        title: title,
        date: date,
        root: root,
        mood: mood,
        tone: tone,
        footer: footer,
        hindi: hindi,
      );
      final data = await img.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
      final png = await img.toByteData(format: ui.ImageByteFormat.png);
      img.dispose();
      if (data == null || png == null) return null;
      final raw = data.buffer.asUint8List();
      final out = png.buffer.asUint8List();
      if (last != null && _same(last, raw)) return out;
      last = Uint8List.fromList(raw);
      if (i == 3) return out;
    }
    return null;
  }

  static bool _same(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i += 7) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

