import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'motion.dart';
import 'womb_figure.dart';

/// The drawing at the head of a week page: one call, no other change needed.
///
/// This is the hand-off to the lane that owns the week pages. It takes a week
/// number and the section's colour from the theme, and it animates itself, so
/// the week page does not have to own a controller, a ticker or a reduce-motion
/// check to have a moving drawing on it.
///
///   WeekHeadArt(week: 22)
///
/// The drawing is square and the box is [height] tall; it is meant to sit above
/// the week's title, not behind it, because a figure behind a paragraph is a
/// figure nobody can read.
///
/// It is one drawing of the baby per page and it is the measured one. The week
/// number is not in the art: the app bar already says which week this is, and a
/// number inside the picture would be a second, smaller answer to a question
/// the page has already answered.
class WeekHeadArt extends StatelessWidget {
  const WeekHeadArt({
    super.key,
    required this.week,
    this.height = 200,
    this.semanticsLabel,
    this.settle = 0.5,
  });

  final int week;
  final double height;

  /// What a screen reader says instead of the picture. Pass the week's own
  /// sentence; left null, the drawing is skipped by the reader.
  final String? semanticsLabel;

  /// Where the drawing rests when motion is off.
  final double settle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: height,
      child: DrawnArt(
        aspect: 1,
        settle: settle,
        period: const Duration(seconds: 9),
        semanticsLabel: semanticsLabel,
        build: (t) => WeekHeadPainter(
          t: t,
          week: week,
          primary: scheme.primary,
          feel: scheme.secondary,
          surface: scheme.surface,
        ),
      ),
    );
  }
}

/// The halo and the baby, drawn as one picture on one clock.
///
/// The halo is the head's own light: a soft ring of the section's colour behind
/// the water, opening and closing once every nine seconds. It is what makes the
/// head read as a scan window with a lamp behind it rather than a sticker of a
/// baby, and it is the one thing on the page that moves at a rate slower than
/// the figure's own rock, so the two rhythms never line up into a metronome.
///
/// The figure itself is [WombFigure], unchanged and measured, so the head, the
/// signature page and anything else that draws the baby are the same drawing at
/// the same week. Two drawings of the same baby that disagree is the one thing
/// a reader who is pregnant will notice immediately.
class WeekHeadPainter extends CustomPainter {
  const WeekHeadPainter({
    required this.t,
    required this.week,
    required this.primary,
    required this.feel,
    required this.surface,
    this.ground = true,
  });

  /// Position in the cycle, 0 to 1.
  final double t;
  final int week;
  final Color primary;
  final Color feel;
  final Color surface;

  /// Whether the water paints its own tinted ground. The week page keeps it;
  /// the home hero passes false so the drawing sits on the page rather than in
  /// a card.
  final bool ground;

  /// Where the water sits, as a fraction of the box. The halo is centred on the
  /// same point, so the light comes from behind the sac rather than from the
  /// middle of the widget, which are two different places at the top of a page.
  static const Offset _waterCentre = Offset(0.5, 0.52);

  /// The halo's breath, 0 at the start of the cycle and 1 at its peak. Cosine
  /// rather than sine so the still pose, which is half way, is a half-open
  /// breath and not a closed one.
  static double breathAt(double t) => 0.5 - 0.5 * math.cos(t * 2 * math.pi);

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final centre = Offset(size.width * _waterCentre.dx, size.height * _waterCentre.dy);
    final breath = breathAt(t);

    // The figure first, then its light: a glow drawn under the water is drawn
    // under the wash that belongs to the water, and two translucent mints on
    // top of each other are still one mint. A halo nobody can see is a halo
    // that is not there.
    WombFigure(
      t: t,
      week: week,
      primary: primary,
      feel: feel,
      surface: surface,
      ground: ground,
    ).paint(canvas, size);

    // A ring, not a disc: transparent through the middle so the baby is never
    // dimmed, brightest in a band outside the water, and gone by the edge of
    // the box. A hard-edged ring would read as a badge; this has no edge.
    final r = s * (0.54 + 0.035 * breath);
    canvas.drawCircle(
      centre,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            primary.withValues(alpha: 0),
            primary.withValues(alpha: 0.20 * (0.45 + 0.55 * breath)),
            primary.withValues(alpha: 0),
          ],
          stops: const [0.42, 0.66, 1.0],
        ).createShader(Rect.fromCircle(center: centre, radius: r)),
    );
  }

  @override
  bool shouldRepaint(WeekHeadPainter old) =>
      old.t != t ||
      old.week != week ||
      old.primary != primary ||
      old.feel != feel ||
      old.surface != surface ||
      old.ground != ground;
}
