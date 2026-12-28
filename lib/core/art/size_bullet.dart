import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A mark the size of a bullet, for the block that says what the baby weighs.
///
/// The block used to carry a 64px painted picture of the fruit, and a picture
/// that size is a subject: a woman reads "about the size of a carrot" beside a
/// drawing of a carrot and the drawing is what she remembers, including when
/// the drawing is a stand-in for a lentil it cannot show. So the picture goes
/// and the words keep the fact, with a small mark at the weight of a bullet to
/// say "this line is about produce" and nothing more. At 14 pixels nothing can
/// be mistaken for a measurement.
///
/// It takes the block's ink rather than a colour of its own: a coloured bullet
/// is a badge, and the sentence is the subject here, not the glyph.
class SizeBullet extends StatelessWidget {
  const SizeBullet({
    super.key,
    required this.sizeEn,
    this.size = 14,
    this.color,
  });

  /// The spec's own English size key, so the Arabic page finds the same mark as
  /// the English one.
  final String sizeEn;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ink = color ?? Theme.of(context).colorScheme.onSurfaceVariant;
    // The mark is a bullet, so it grows with the words it belongs to: at 200%
    // text a 14px mark beside a 32px sentence is a speck, and a speck in a
    // column of marks reads as a fault. It is the reader's text size that
    // decides, not ours.
    final scaled = MediaQuery.textScalerOf(context).scale(size);
    return SizedBox(
      width: scaled,
      height: scaled,
      child: CustomPaint(painter: _BulletPainter(sizeEn: sizeEn, ink: ink)),
    );
  }
}

/// Round fruit, long root, everything else a seed. Three shapes cover every
/// size the spec uses, and a size that matches none of them still gets a mark,
/// because a missing mark in a column of marks reads as a fault.
enum _Kind { fruit, root, seed }

_Kind _kindOf(String sizeEn) {
  final s = sizeEn.trim().toLowerCase();
  if (s.contains('carrot') || s.contains('courgette') || s.contains('banana')) {
    return _Kind.root;
  }
  if (s.contains('lemon') ||
      s.contains('avocado') ||
      s.contains('apple') ||
      s.contains('orange') ||
      s.contains('grapefruit') ||
      s.contains('mango') ||
      s.contains('pear') ||
      s.contains('plum') ||
      s.contains('peach') ||
      s.contains('melon') ||
      s.contains('tomato') ||
      s.contains('onion') ||
      s.contains('potato')) {
    return _Kind.fruit;
  }
  return _Kind.seed;
}

class _BulletPainter extends CustomPainter {
  const _BulletPainter({required this.sizeEn, required this.ink});

  final String sizeEn;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final fill = Paint()..color = ink.withValues(alpha: 0.70);
    final stem = Paint()
      ..color = ink.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.075
      ..strokeCap = StrokeCap.round;

    switch (_kindOf(sizeEn)) {
      case _Kind.fruit:
        // A body with a stem and one leaf: enough to read as produce, too
        // little to read as a particular fruit.
        final body = Rect.fromCircle(center: Offset(s * 0.50, s * 0.60), radius: s * 0.31);
        canvas.drawOval(body, fill);
        canvas.drawLine(Offset(s * 0.50, s * 0.30), Offset(s * 0.50, s * 0.14), stem);
        canvas.drawPath(
          Path()
            ..moveTo(s * 0.52, s * 0.20)
            ..quadraticBezierTo(s * 0.74, s * 0.06, s * 0.80, s * 0.24)
            ..quadraticBezierTo(s * 0.66, s * 0.30, s * 0.52, s * 0.20),
          fill,
        );
      case _Kind.root:
        // A tapered root, wide at the shoulder, with two short greens.
        // Plump at the shoulder and round at the tip: a narrow taper reads as
        // a downward arrow at this size, and an arrow beside a sentence reads
        // as a direction rather than as produce.
        final root = Path()
          ..moveTo(s * 0.28, s * 0.42)
          ..quadraticBezierTo(s * 0.26, s * 0.26, s * 0.50, s * 0.24)
          ..quadraticBezierTo(s * 0.74, s * 0.26, s * 0.72, s * 0.42)
          ..quadraticBezierTo(s * 0.66, s * 0.70, s * 0.50, s * 0.82)
          ..quadraticBezierTo(s * 0.34, s * 0.70, s * 0.28, s * 0.42)
          ..close();
        canvas.drawPath(root, fill);
        for (final dx in const [-0.14, 0.0, 0.14]) {
          canvas.drawLine(
            Offset(s * (0.50 + dx * 0.5), s * 0.26),
            Offset(s * (0.50 + dx), s * 0.06),
            stem,
          );
        }
      case _Kind.seed:
        canvas.drawOval(
          Rect.fromCenter(center: Offset(s * 0.50, s * 0.56), width: s * 0.40, height: s * 0.46),
          fill,
        );
        canvas.drawPath(
          Path()
            ..moveTo(s * 0.50, s * 0.30)
            ..quadraticBezierTo(s * 0.56, s * 0.16, s * 0.66, s * 0.18),
          stem,
        );
    }
  }

  @override
  bool shouldRepaint(_BulletPainter old) => old.sizeEn != sizeEn || old.ink != ink;
}
