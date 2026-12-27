
import 'package:material_ui/material_ui.dart';

/// The app's own drawings.
///
/// Everything here is painted from primitives rather than shipped as an image,
/// for two reasons. An image is a fixed size that either blurs on a large phone
/// or wastes a download on a small one, and every image in this app would have
/// to be drawn twice, once for each direction, because a picture of a calendar
/// does not mirror itself. A painter takes the colour scheme it is given, lays
/// itself out in the space it is offered, and reads the same in Arabic.
///
/// The rule they all follow: nothing is decoration. Each one carries the idea of
/// the screen it sits on - the arc is the forty-two weeks and where she is in
/// them, the shield is the call-today list, the card is a week. A grey box would
/// be a placeholder; these are not.

/// The hero: the forty-two weeks as an arc, with the week she is in marked.
class BumpArcPainter extends CustomPainter {
  const BumpArcPainter({
    required this.week,
    required this.primary,
    required this.secondary,
    required this.surface,
  });

  /// The gestational week, 0 to 42. Zero draws the arc with nothing marked,
  /// which is what a person who has not set a date yet sees.
  final int week;
  final Color primary;
  final Color secondary;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(26)),
      Paint()
        // A plain Alignment, not a directional one: a painter is given a
        // canvas and no Directionality, so a directional alignment throws when
        // the gradient is built. The gradient is a wash behind the arc and does
        // not need to mirror.
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            primary.withValues(alpha: 0.13),
            primary.withValues(alpha: 0.05),
          ],
        ).createShader(rect),
    );

    // The arc runs below the middle, so the dots sit in the lower half of the
    // card and the top stays quiet for the words above it.
    final start = Offset(size.width * 0.10, size.height * 0.86);
    final end = Offset(size.width * 0.90, size.height * 0.86);
    final control = Offset(size.width * 0.5, size.height * 0.02);
    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round
        ..color = primary.withValues(alpha: 0.30),
    );

    // Forty-two markers along the curve: one per week. Past ones are filled,
    // the current one is larger with a halo, future ones are open circles.
    final metric = path.computeMetrics().first;
    for (var i = 1; i <= 42; i++) {
      final t = i / 42;
      final point = metric.getTangentForOffset(metric.length * t)?.position;
      if (point == null) continue;
      final isNow = i == week;
      final past = i < week;
      if (isNow) {
        canvas.drawCircle(point, 11, Paint()..color = primary.withValues(alpha: 0.18));
        canvas.drawCircle(point, 6.5, Paint()..color = primary);
      } else if (past) {
        canvas.drawCircle(point, 3.4, Paint()..color = primary.withValues(alpha: 0.70));
      } else {
        canvas.drawCircle(
          point,
          3.0,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6
            ..color = primary.withValues(alpha: 0.42),
        );
      }
    }

    // A soft horizon under the arc, so the card does not float in nothing.
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 1.06),
      size.width * 0.42,
      Paint()..color = surface.withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(BumpArcPainter old) => old.week != week || old.primary != primary;
}


/// The one picture on the log's step screens: where you are in the steps.
class StepProgressPainter extends CustomPainter {
  const StepProgressPainter({
    required this.step,
    required this.total,
    required this.primary,
    required this.surface,
  });

  final int step;
  final int total;
  final Color primary;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final gap = size.width / (total * 2);
    for (var i = 0; i < total; i++) {
      final cx = gap + i * gap * 2;
      final filled = i <= step;
      canvas.drawCircle(
        Offset(cx, size.height / 2),
        filled ? 5.5 : 4,
        filled ? (Paint()..color = primary) : (Paint()..color = primary.withValues(alpha: 0.22)),
      );
    }
  }

  @override
  bool shouldRepaint(StepProgressPainter old) => old.step != step || old.total != total;
}
