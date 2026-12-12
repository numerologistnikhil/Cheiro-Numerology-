import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A soft number mandala (rings, nine petals, nine dots) drawn in code.
/// Used as a quiet background to give screens a premium, spiritual feel.
class MandalaPainter extends CustomPainter {
  const MandalaPainter(this.color, this.turn);
  final Color color;

  /// Rotation in turns (0..1).
  final double turn;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..color = color;
    final fill = Paint()
      ..style = PaintingStyle.fill
      ..color = color;
    canvas.drawCircle(c, r * 0.98, line);
    canvas.drawCircle(c, r * 0.82, line);
    canvas.drawCircle(c, r * 0.46, line);
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(turn * 2 * math.pi);
    for (var i = 0; i < 9; i++) {
      canvas.save();
      canvas.rotate(i * 2 * math.pi / 9);
      final petal = Rect.fromCenter(
          center: Offset(0, -r * 0.64), width: r * 0.26, height: r * 0.5);
      canvas.drawOval(petal, line);
      canvas.drawCircle(Offset(0, -r * 0.9), r * 0.028, fill);
      canvas.restore();
    }
    for (var i = 0; i < 36; i++) {
      canvas.save();
      canvas.rotate(i * 2 * math.pi / 36);
      canvas.drawLine(Offset(0, -r * 0.82), Offset(0, -r * (i.isEven ? 0.74 : 0.78)), line);
      canvas.restore();
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(MandalaPainter old) => old.turn != turn || old.color != color;
}

/// The mandala, turning very slowly (one turn in two minutes).
class MandalaBackdrop extends StatefulWidget {
  const MandalaBackdrop({
    super.key,
    this.size = 200,
    this.color = const Color(0xFFC9A24A),
    this.opacity = 0.16,
  });

  final double size;
  final Color color;
  final double opacity;

  @override
  State<MandalaBackdrop> createState() => _MandalaBackdropState();
}

class _MandalaBackdropState extends State<MandalaBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 120))
        ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => CustomPaint(
            painter: MandalaPainter(
                widget.color.withOpacity(widget.opacity), _c.value),
          ),
        ),
      ),
    );
  }
}
