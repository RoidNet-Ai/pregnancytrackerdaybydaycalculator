import 'package:material_ui/material_ui.dart';

import 'motion.dart';

/// The whole pregnancy as one line of marks, with her place on it.
///
/// Not a chart and not navigation: nothing here is tappable, because 42 marks
/// cannot each own a thumb and a figure that snaps to the nearest week is a
/// figure that opens the wrong one. The list underneath is the way in; this is
/// the answer to "where am I", and it is the first thing on the screen so she
/// does not have to read three lines of prose to get it.
class WeeksRuler extends StatelessWidget {
  const WeeksRuler({
    super.key,
    required this.weeks,
    required this.current,
    required this.rtl,
    this.semanticsLabel,
  });

  /// Every week the list holds, in order.
  final List<int> weeks;

  /// The week she is in, or null when the app does not know it yet.
  final int? current;

  /// First week on the right.
  final bool rtl;

  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return StillArt(
      painter: WeeksRulerPainter(
        weeks: weeks,
        current: current,
        rtl: rtl,
        primary: scheme.primary,
        faint: scheme.outlineVariant,
        ink: scheme.onSurfaceVariant,
        labelStyle: text.labelSmall ?? const TextStyle(),
      ),
      aspect: 320 / 64,
      semanticsLabel: semanticsLabel,
    );
  }
}

class WeeksRulerPainter extends CustomPainter {
  WeeksRulerPainter({
    required this.weeks,
    required this.current,
    required this.rtl,
    required this.primary,
    required this.faint,
    required this.ink,
    required this.labelStyle,
  });

  final List<int> weeks;
  final int? current;
  final bool rtl;
  final Color primary;
  final Color faint;
  final Color ink;
  final TextStyle labelStyle;

  /// The only weeks numbered under the line. Forty-two numbers would be a
  /// table; four give the scale without asking her to read it.
  static const List<int> _anchors = [1, 12, 28, 42];

  @override
  void paint(Canvas canvas, Size size) {
    paintInDesignBox(canvas, size, _paint, design: const Size(320, 64));
  }

  void _paint(Canvas canvas, Size design) {
    if (weeks.isEmpty) return;
    const left = 14.0;
    final right = design.width - 14;
    const baseY = 34.0;
    final n = weeks.length;
    final pitch = n <= 1 ? 0.0 : (right - left) / (n - 1);

    double xFor(int index) {
      final x = rtl ? right - pitch * index : left + pitch * index;
      return x;
    }

    final tick = Paint()
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < n; i++) {
      final week = weeks[i];
      final x = xFor(i);
      final isCurrent = current != null && week == current;
      if (isCurrent) continue; // drawn last, over the line
      final past = current != null && week < current!;
      canvas.drawLine(
        Offset(x, past ? baseY - 12 : baseY - 7),
        Offset(x, baseY),
        tick..color = past ? primary : faint,
      );
    }

    // The axis the ticks stand on, faint enough to be a floor and not a rule.
    canvas.drawLine(
      const Offset(left, baseY + 1),
      Offset(right, baseY + 1),
      Paint()
        ..color = faint.withValues(alpha: 0.35)
        ..strokeWidth = 1,
    );

    final here = current == null ? null : weeks.indexOf(current!);
    if (here != null && here >= 0) {
      final x = xFor(here);
      canvas.drawLine(Offset(x, baseY - 22), Offset(x, baseY), tick..color = primary..strokeWidth = 3);
      canvas.drawCircle(Offset(x, baseY - 27), 4.5, Paint()..color = primary);
      _label(canvas, design, '${weeks[here]}', x, baseY + 12, primary, bold: true);
    }

    for (final anchor in _anchors) {
      if (current == anchor) continue; // her own number already stands there
      final i = weeks.indexOf(anchor);
      if (i < 0) continue;
      _label(canvas, design, '$anchor', xFor(i), baseY + 12, ink.withValues(alpha: 0.7), bold: false);
    }
  }

  void _label(Canvas canvas, Size design, String text, double x, double y, Color colour,
      {required bool bold}) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: labelStyle.copyWith(
          color: colour,
          fontSize: 10,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final dx = (x - painter.width / 2).clamp(0.0, design.width - painter.width);
    painter.paint(canvas, Offset(dx, y));
  }

  @override
  bool shouldRepaint(WeeksRulerPainter old) =>
      old.weeks != weeks ||
      old.current != current ||
      old.rtl != rtl ||
      old.primary != primary ||
      old.faint != faint ||
      old.ink != ink ||
      old.labelStyle != labelStyle;
}
