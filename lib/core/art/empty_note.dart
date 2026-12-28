import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// What an empty screen is about. One subject per kind of nothing, because a
/// blank rectangle reads as a fault and the same little drawing everywhere
/// reads as a template.
enum EmptySubject { entries, search, kicks, appointments, chart }

/// The drawing for a screen with nothing on it yet.
///
/// An empty state is not a placeholder: it is the first thing a new install
/// shows on four screens, and a grey sentence in the middle of white reads as
/// something broken rather than something not started. So it gets the same
/// treatment as the rest of the app: a drawn mark in code, in the section's
/// colour, with the sentence under it saying what will appear here and how.
///
/// It does not move. A drawing that breathes on an empty screen is a drawing
/// that looks like it is waiting for something, and the reader is the one who
/// has to do the something.
///
///   EmptyArt(subject: EmptySubject.entries, text: t('no_entries', lang))
class EmptyArt extends StatelessWidget {
  const EmptyArt({
    super.key,
    required this.subject,
    required this.text,
    this.hint,
    this.size = 96,
  });

  final EmptySubject subject;
  final String text;

  /// The second line: what to do about it. Optional, and never a command.
  final String? hint;

  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: EmptyArtPainter(
                subject: subject,
                ink: scheme.onSurfaceVariant,
                accent: scheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
          ),
          if (hint != null) ...[
            const SizedBox(height: 4),
            Text(
              hint!,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant.withValues(alpha: 0.8),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class EmptyArtPainter extends CustomPainter {
  const EmptyArtPainter({
    required this.subject,
    required this.ink,
    required this.accent,
  });

  final EmptySubject subject;
  final Color ink;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.028
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = ink.withValues(alpha: 0.55);
    final soft = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.022
      ..strokeCap = StrokeCap.round
      ..color = ink.withValues(alpha: 0.28);
    final accentFill = Paint()..color = accent.withValues(alpha: 0.85);

    switch (subject) {
      case EmptySubject.entries:
        // A page with nothing written on it, and a pencil waiting at the foot.
        final page = RRect.fromRectAndRadius(
          Rect.fromLTWH(s * 0.24, s * 0.14, s * 0.52, s * 0.62),
          Radius.circular(s * 0.06),
        );
        canvas.drawRRect(page, line);
        for (var i = 0; i < 3; i++) {
          final y = s * (0.30 + i * 0.13);
          canvas.drawLine(Offset(s * 0.34, y), Offset(s * (0.62 - i * 0.06), y), soft);
        }
        canvas.save();
        canvas.translate(s * 0.30, s * 0.84);
        canvas.rotate(-0.5);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: s * 0.34, height: s * 0.09),
            Radius.circular(s * 0.045),
          ),
          accentFill,
        );
        canvas.drawPath(
          Path()
            ..moveTo(s * 0.17, s * 0.0)
            ..lineTo(s * 0.23, s * -0.03)
            ..lineTo(s * 0.23, s * 0.03)
            ..close(),
          Paint()..color = ink.withValues(alpha: 0.75),
        );
        canvas.restore();

      case EmptySubject.search:
        // A magnifier over three dots that are not it.
        final centre = Offset(s * 0.44, s * 0.42);
        canvas.drawCircle(centre, s * 0.22, line);
        canvas.drawLine(
          centre + Offset(s * 0.16, s * 0.16),
          centre + Offset(s * 0.34, s * 0.34),
          line,
        );
        for (final p in [
          Offset(s * 0.72, s * 0.70),
          Offset(s * 0.80, s * 0.58),
          Offset(s * 0.66, s * 0.80),
        ]) {
          canvas.drawCircle(p, s * 0.022, Paint()..color = ink.withValues(alpha: 0.25));
        }

      case EmptySubject.kicks:
        // A movement, not a counter and not a signal: one mark, and the trail
        // it left. Three arcs opening upward read as wifi, which is the wrong
        // picture for a kick.
        final lead = Offset(s * 0.62, s * 0.40);
        for (var i = 1; i <= 3; i++) {
          canvas.drawCircle(
            lead + Offset(-s * 0.13 * i, s * 0.10 * i),
            s * (0.052 - 0.011 * i),
            Paint()..color = ink.withValues(alpha: 0.34 - 0.08 * i),
          );
        }
        canvas.drawCircle(lead, s * 0.058, accentFill);

      case EmptySubject.appointments:
        // A month with nothing marked: the grid is there, the mark is not.
        final body = RRect.fromRectAndRadius(
          Rect.fromLTWH(s * 0.18, s * 0.24, s * 0.64, s * 0.56),
          Radius.circular(s * 0.06),
        );
        canvas.drawRRect(body, line);
        canvas.drawLine(Offset(s * 0.18, s * 0.40), Offset(s * 0.82, s * 0.40), line);
        for (final x in [s * 0.34, s * 0.5, s * 0.66]) {
          canvas.drawLine(Offset(x, s * 0.18), Offset(x, s * 0.30), soft);
        }
        for (var r = 0; r < 3; r++) {
          for (var c = 0; c < 3; c++) {
            canvas.drawCircle(
              Offset(s * (0.32 + c * 0.18), s * (0.52 + r * 0.12)),
              s * 0.018,
              Paint()..color = ink.withValues(alpha: 0.22),
            );
          }
        }

      case EmptySubject.chart:
        // Axes, and nothing on them. No line and no points: a line drawn on an
        // empty chart is a trend she has not recorded, and the first thing a
        // pregnant woman reads off a chart is the shape of it.
        canvas.drawLine(Offset(s * 0.18, s * 0.16), Offset(s * 0.18, s * 0.80), soft);
        canvas.drawLine(Offset(s * 0.18, s * 0.80), Offset(s * 0.86, s * 0.80), soft);
        for (var i = 1; i <= 3; i++) {
          final y = s * (0.80 - 0.16 * i);
          canvas.drawLine(Offset(s * 0.14, y), Offset(s * 0.20, y), soft);
        }
        for (var i = 1; i <= 3; i++) {
          final x = s * (0.18 + 0.17 * i);
          canvas.drawLine(Offset(x, s * 0.80), Offset(x, s * 0.85), soft);
        }

    }
  }

  @override
  bool shouldRepaint(EmptyArtPainter old) =>
      old.subject != subject || old.ink != ink || old.accent != accent;
}
