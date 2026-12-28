import 'package:material_ui/material_ui.dart';

import 'motion.dart';
import 'week_head.dart';

/// The copy the hero needs, handed in rather than looked up.
///
/// The home page owns its strings; this widget owns the arrangement. Taking the
/// words as parameters keeps the drawing from growing a second string table and
/// keeps the language audit in one place.
class HomeHeroCopy {
  const HomeHeroCopy({
    required this.weekLabel,
    required this.artLabel,
    required this.title,
    required this.sentence,
    required this.logToday,
    required this.kicks,
    required this.appointments,
    required this.allTools,
  });

  /// The week, said with the date it is counted from.
  ///
  /// A function rather than a string because the number is only true when it
  /// says what it counts: the app counts sevens from the first day of her last
  /// period, and a woman who entered that date three weeks ago should not have
  /// to remember which date she gave. One source - the same date the number is
  /// computed from - so the label cannot drift from the value.
  final String Function(int week, DateTime from) weekLabel;

  /// The drawing, said out loud.
  ///
  /// Built from the same week and the same title the picture is built from, so
  /// a reader who cannot see it gets the facts it carries rather than the
  /// title alone.
  final String Function(int week, String title) artLabel;

  final String title;
  final String sentence;
  final String logToday;
  final String kicks;
  final String appointments;
  final String allTools;
}

/// The top of the home page: her week, one sentence, one drawing, and a door.
///
/// What this answers is the only question worth answering in the first two
/// seconds: which week am I in and what is happening now. So the week is the
/// biggest thing on the screen, the sentence under it is the week's own, and
/// the drawing is the measured baby at that week, without a card around it.
///
///   HomeHero(week: 23, copy: copy, onOpenWeek: ..., ...)
class HomeHero extends StatelessWidget {
  const HomeHero({
    super.key,
    required this.week,
    required this.startedOn,
    required this.copy,
    required this.onOpenWeek,
    required this.onLog,
    required this.onKicks,
    required this.onAppointments,
    required this.onAllTools,
    this.drawingHeight = 180,
  });

  final int week;

  /// The day the count runs from: the first day of her last period.
  final DateTime startedOn;

  final HomeHeroCopy copy;

  /// One tap from the hero to the week in full, which is where the long
  /// signature drawing lives now that the home page carries only one drawing.
  final VoidCallback onOpenWeek;
  final VoidCallback onLog;
  final VoidCallback onKicks;
  final VoidCallback onAppointments;
  final VoidCallback onAllTools;

  final double drawingHeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // The numeral is the biggest thing on the screen, and it stops growing at
    // 140% of its size: past that a number set in a display face eats the
    // title, the sentence and the drawing, and the week is still just a number.
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.4);
    // Past 130% the numeral and the title cannot share a line without the
    // title being cut, and three tool tiles across cannot hold their own
    // labels. So the layout changes rather than the words: the title goes
    // under the numeral, and the tools become rows.
    final big = MediaQuery.textScalerOf(context).scale(14) / 14 > 1.3;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The date is the quietest line on the screen, not the loudest. It was
        // set in the palette's own colour at title size, which made the least
        // important line on the page read as its heading and cost two big lines
        // at 200%. Small, secondary, above the numeral: it is a footnote to the
        // number, and the week's sentence is what the eye should land on.
        Text(
          copy.weekLabel(week, startedOn),
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        if (big)
          // The numeral and the title stay one thing even at 200%: the title
          // wraps beside the numeral rather than dropping below it, because a
          // number on its own line reads as a separate fact from the sentence
          // it belongs to.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.4,
                child: Text(
                  '$week',
                  textScaler: scaler,
                  style: theme.textTheme.displayLarge?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                    height: 0.95,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    copy.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      height: 1.25,
                      fontWeight: FontWeight.w400,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
              ),
            ],
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.4,
                child: Text(
                  '$week',
                  textScaler: scaler,
                  style: theme.textTheme.displayLarge?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                    height: 0.95,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  copy.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(height: 1.25),
                ),
              ),
            ],
          ),
        const SizedBox(height: 8),
        // One sentence, then the drawing. The line that used to stand here -
        // the door to the red flags - is in the app bar on every screen, which
        // is where a safety net belongs; as a line above the drawing it cost a
        // whole row of the first screen at every text size, and the owner's rule
        // is that what the page is for sits above the fold.
        //
        // At 200% that sentence is six or seven lines on a 320-wide phone, which
        // is taller than the drawing itself: it moves under the drawing there,
        // because the week and the picture are what the page is for and the
        // sentence is what the page is. Nothing is cut, only reordered.
        if (!big) Text(copy.sentence, style: theme.textTheme.bodyLarge),
        const SizedBox(height: 8),
        // The drawing, tappable: it is the way to the week in full.
        InkWell(
          onTap: onOpenWeek,
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            // The drawing keeps its height at every text size. It used to grow
            // by 40% in the large-text layout, which made the words and the
            // picture both taller and pushed the picture itself off the first
            // screen - the opposite of what a subject of the page should do.
            height: drawingHeight,
            child: DrawnArt(
              aspect: 1,
              settle: 0.5,
              period: const Duration(seconds: 9),
              semanticsLabel: copy.artLabel(week, copy.title),
              build: (t) => WeekHeadPainter(
                t: t,
                week: week,
                primary: scheme.primary,
                feel: scheme.secondary,
                surface: scheme.surface,
                ground: false,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        if (big) ...[
          Text(copy.sentence, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 8),
        ],
        if (big)
          Column(
            children: [
              for (final tool in [
                (Icons.edit_note, copy.logToday, onLog),
                (Icons.timeline, copy.kicks, onKicks),
                (Icons.event_available, copy.appointments, onAppointments),
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: tool.$3,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                      decoration: BoxDecoration(
                        color: scheme.primary.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Icon(tool.$1, color: scheme.primary, size: 22),
                          const SizedBox(width: 12),
                          Expanded(child: Text(tool.$2, style: theme.textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          )
        else
          Row(
            children: [
              for (final tool in [
                (Icons.edit_note, copy.logToday, onLog),
                (Icons.timeline, copy.kicks, onKicks),
                (Icons.event_available, copy.appointments, onAppointments),
              ])
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: InkWell(
                      onTap: tool.$3,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                        decoration: BoxDecoration(
                          color: scheme.primary.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Icon(tool.$1, color: scheme.primary, size: 22),
                            const SizedBox(height: 6),
                            Text(
                              tool.$2,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        const SizedBox(height: 4),
        TextButton(
          onPressed: onAllTools,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            alignment: AlignmentDirectional.centerStart,
          ),
          child: Text(copy.allTools),
        ),
      ],
    );
  }
}
