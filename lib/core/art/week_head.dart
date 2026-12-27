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
        build: (t) => WombFigure(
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
