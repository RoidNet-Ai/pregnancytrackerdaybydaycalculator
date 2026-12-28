import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The three panels a person sees before anything else, drawn in code.
///
/// They used to be three webp files. A raster picture in the first screen is
/// the worst place for one: it goes soft on a large phone, it cannot take the
/// section's colour, and it is the one asset in the app that cannot follow the
/// palette when the palette changes. These are drawn from the same primitives
/// as the rest of the art, so they scale to any density and take the theme.
///
/// Each panel is one idea and nothing moves: the swipe is the interaction.
enum OnboardingPanel { week, schedule, call }

class OnboardingArt extends StatelessWidget {
  const OnboardingArt({super.key, required this.panel, this.semanticsLabel});

  final OnboardingPanel panel;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final painter = OnboardingArtPainter(
      panel: panel,
      primary: scheme.primary,
      feel: scheme.secondary,
      ink: scheme.onSurface,
      surface: scheme.surface,
    );
    return Semantics(
      label: semanticsLabel,
      image: true,
      child: AspectRatio(
        aspectRatio: 1,
        child: CustomPaint(painter: painter),
      ),
    );
  }
}

class OnboardingArtPainter extends CustomPainter {
  const OnboardingArtPainter({
    required this.panel,
    required this.primary,
    required this.feel,
    required this.ink,
    required this.surface,
  });

  final OnboardingPanel panel;
  final Color primary;
  final Color feel;
  final Color ink;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.010
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = ink.withValues(alpha: 0.55);
    final faint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.008
      ..strokeCap = StrokeCap.round
      ..color = ink.withValues(alpha: 0.20);
    final wash = Paint()..color = primary.withValues(alpha: 0.07);

    switch (panel) {
      case OnboardingPanel.week:
        // A page, its lines, one line marked: the week is a page you can
        // finish. The sheet under it says it is one of a set.
        final page = RRect.fromRectAndRadius(
          Rect.fromLTWH(s * 0.22, s * 0.14, s * 0.52, s * 0.70),
          Radius.circular(s * 0.05),
        );
        canvas.drawRRect(
          page.shift(Offset(s * 0.035, s * 0.03)),
          Paint()..color = primary.withValues(alpha: 0.10),
        );
        canvas.drawRRect(page, Paint()..color = surface);
        canvas.drawRRect(page, line);
        // A tab at the head, like a bookmark, in the section colour.
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.30, s * 0.09, s * 0.16, s * 0.08),
            Radius.circular(s * 0.02),
          ),
          Paint()..color = primary.withValues(alpha: 0.85),
        );
        for (var i = 0; i < 5; i++) {
          final y = s * (0.28 + i * 0.10);
          final long = i != 2;
          canvas.drawLine(
            Offset(s * 0.30, y),
            Offset(s * (long ? 0.66 : 0.52), y),
            i == 2 ? (Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = s * 0.022
              ..strokeCap = StrokeCap.round
              ..color = primary.withValues(alpha: 0.55)) : faint,
          );
        }

      case OnboardingPanel.schedule:
        // A schedule: four stops on one line, the one that is next marked, and
        // the ones behind it filled. Order is the whole point of the panel.
        final x = s * 0.28;
        canvas.drawLine(Offset(x, s * 0.18), Offset(x, s * 0.84), faint);
        for (var i = 0; i < 4; i++) {
          final y = s * (0.22 + i * 0.20);
          final done = i == 0;
          final next = i == 1;
          if (next) {
            canvas.drawCircle(Offset(x, y), s * 0.055, wash);
          }
          canvas.drawCircle(
            Offset(x, y),
            s * (next ? 0.030 : 0.024),
            Paint()
              ..color = next
                  ? primary
                  : (done ? primary.withValues(alpha: 0.55) : ink.withValues(alpha: 0.22)),
          );
          final w = i == 1 ? 0.34 : 0.26;
          canvas.drawLine(
            Offset(x + s * 0.09, y),
            Offset(x + s * (0.09 + w), y),
            i == 1
                ? (Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = s * 0.020
                  ..strokeCap = StrokeCap.round
                  ..color = primary.withValues(alpha: 0.85))
                : faint,
          );
          if (i == 1) {
            canvas.drawLine(
              Offset(x + s * 0.09, y + s * 0.045),
              Offset(x + s * 0.28, y + s * 0.045),
              faint,
            );
          }
        }

      case OnboardingPanel.call:
        // A phone with one line marked and the handset beside it. No red, no
        // triangle, no pulse: this is the panel that says help is one tap
        // away, and an alarm on the first screen teaches people to ignore it.
        final phone = RRect.fromRectAndRadius(
          Rect.fromLTWH(s * 0.26, s * 0.16, s * 0.34, s * 0.66),
          Radius.circular(s * 0.06),
        );
        canvas.drawRRect(phone, Paint()..color = surface);
        canvas.drawRRect(phone, line);
        canvas.drawLine(
          Offset(s * 0.39, s * 0.21),
          Offset(s * 0.47, s * 0.21),
          faint,
        );
        for (var i = 0; i < 3; i++) {
          final y = s * (0.34 + i * 0.12);
          canvas.drawLine(
            Offset(s * 0.31, y),
            Offset(s * (i == 1 ? 0.55 : 0.49), y),
            i == 1
                ? (Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = s * 0.020
                  ..strokeCap = StrokeCap.round
                  ..color = primary.withValues(alpha: 0.85))
                : faint,
          );
        }
        // The handset: a receiver, drawn as one thick curved bar with two
        // ends. The first pass was a closed blob that read as a leaf.
        canvas.save();
        canvas.translate(s * 0.74, s * 0.42);
        canvas.rotate(-0.62);
        canvas.drawPath(
          Path()
            ..moveTo(-s * 0.07, s * 0.09)
            ..quadraticBezierTo(-s * 0.10, -s * 0.02, -s * 0.045, -s * 0.08)
            ..lineTo(s * 0.045, -s * 0.08)
            ..quadraticBezierTo(s * 0.10, -s * 0.02, s * 0.07, s * 0.09),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = s * 0.045
            ..strokeCap = StrokeCap.round
            ..color = primary.withValues(alpha: 0.85),
        );
        canvas.drawCircle(Offset(-s * 0.075, s * 0.10), s * 0.032, Paint()..color = primary.withValues(alpha: 0.85));
        canvas.drawCircle(Offset(s * 0.075, s * 0.10), s * 0.032, Paint()..color = primary.withValues(alpha: 0.85));
        canvas.restore();
        canvas.drawCircle(Offset(s * 0.745, s * 0.30), s * 0.055, wash);
    }
  }

  @override
  bool shouldRepaint(OnboardingArtPainter old) =>
      old.panel != panel ||
      old.primary != primary ||
      old.feel != feel ||
      old.ink != ink ||
      old.surface != surface;
}
