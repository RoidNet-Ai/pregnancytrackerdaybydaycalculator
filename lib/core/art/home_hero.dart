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
    required this.callLine,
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

  /// The safety door, named. A shield glyph in the app bar is a 24-point target
  /// that names nothing; this says when to call, in words.
  final String callLine;
}

/// The top of the home page: her week, one sentence, one drawing, and a door.
///
/// What this answers is the only question worth answering in the first two
/// seconds: which week am I in and what is happening now. So the week is the
/// biggest thing on the screen, the sentence under it is the week's own, and
/// the drawing is the measured baby at that week, without a card around it.
///
///   HomeHero(week: 23, copy: copy, onOpenWeek: ..., ...)
class HomeHero extends StatefulWidget {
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
    required this.onCall,
    this.drawingHeight,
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

  /// The way to the red flags. A door, not an alarm.
  final VoidCallback onCall;

  /// How tall the drawing is, when the caller wants to say. Null - the default
  /// - means the hero works it out from the space it is given, which is what
  /// the call site should leave it to.
  final double? drawingHeight;

  /// The chrome around the hero on the home page: the app bar, the list's top
  /// padding and its bottom padding. The hero cannot see any of it from inside
  /// itself, so it is named here where the fold test can disagree with it.
  /// Measured at 320x568: hero top 64, content bottom 23 below the hero.
  static const double pageChrome = 88;

  /// The drawing's height for a box of [space] dp, used above 100% text, where
  /// the page is allowed to scroll.
  ///
  /// Calibrated on the two measurements that exist: at 320x568 the page is 45 dp
  /// taller than the screen with a 180 dp drawing and fits at 130; at 640 and
  /// above the full 180 fits. Interpolating only in the band nobody measured
  /// keeps both measured phones exactly where they were.
  static double drawingFor(double space) {
    const full = 180.0;
    const floor = 130.0;
    const low = 568.0;
    const high = 640.0;
    final f = ((space - low) / (high - low)).clamp(0.0, 1.0);
    return floor + (full - floor) * f;
  }

  @override
  State<HomeHero> createState() => _HomeHeroState();
}

class _HomeHeroState extends State<HomeHero> {
  /// The height of everything in the hero that is not the drawing, measured
  /// from the last layout: the whole hero minus the drawing it was given. Null
  /// until the first frame has been laid out.
  double? _others;

  /// The drawing height this frame was built with, so the measurement can
  /// subtract it and leave the words and the doors.
  double _used = 0;

  final GlobalKey _boxKey = GlobalKey();

  // The hero's own fields, read through the widget: the state owns the fit, the
  // widget owns the copy and the callbacks.
  HomeHeroCopy get copy => widget.copy;
  int get week => widget.week;
  DateTime get startedOn => widget.startedOn;
  double? get drawingHeight => widget.drawingHeight;
  VoidCallback get onOpenWeek => widget.onOpenWeek;
  VoidCallback get onLog => widget.onLog;
  VoidCallback get onKicks => widget.onKicks;
  VoidCallback get onAppointments => widget.onAppointments;
  VoidCallback get onAllTools => widget.onAllTools;
  VoidCallback get onCall => widget.onCall;

  /// Reports the hero's laid-out height once per frame, after layout.
  Widget _measuredWrap(Widget child) => NotificationListener<SizeChangedLayoutNotification>(
        onNotification: (n) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final box = _boxKey.currentContext?.findRenderObject();
            if (box is RenderBox && box.hasSize) _measured(box.size.height);
          });
          return true;
        },
        child: SizeChangedLayoutNotifier(
          child: KeyedSubtree(key: _boxKey, child: child),
        ),
      );

  void _measured(double total) {
    final others = total - _used;
    if (_others != null && (_others! - others).abs() < 0.5) return;
    if (!mounted) return;
    setState(() => _others = others);
  }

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
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    final big = scale > 1.3;
    return LayoutBuilder(builder: (context, box) {
      final screen = MediaQuery.sizeOf(context).height;
      final space = box.hasBoundedHeight ? box.maxHeight : screen;
      final ramp = drawingHeight ?? HomeHero.drawingFor(space);
      // At 100% the hero fits itself to the screen: the column is bounded to the
      // viewport minus what the page puts under it, and the drawing is the one
      // child that flexes, so it takes whatever the words and the doors leave.
      // A string that grows a line now costs the drawing a line instead of
      // pushing the safety door off the screen. Above 100% the page is allowed
      // to scroll - it always has - so the drawing keeps its measured height
      // there rather than shrinking to nothing.
      final budget = space - HomeHero.pageChrome;
      final fits = scale <= 1.0;
      // The drawing is the child that gives way, and it gives way by exactly
      // what the words and the doors leave: the rest of the hero is measured on
      // every layout, so a sentence that grows a line costs the drawing a line
      // instead of pushing the safety door off the first screen. The floor keeps
      // it a drawing; past that the page scrolls, as it always has.
      final room = _others == null ? ramp : (budget - _others!).clamp(96.0, ramp);
      final drawing = fits ? room : ramp;
      _used = big ? ramp * 0.6 : drawing;
      final Widget art = SizedBox(
        height: big ? ramp * 0.6 : drawing,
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
      );
      final column = Column(
      mainAxisSize: MainAxisSize.min,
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
        // The drawing, tappable: it is the way to the week in full. It is the
        // child that flexes when the hero is fitting itself to the screen, so
        // the Flexible has to be the Column's own child - a Flexible wrapped in
        // an InkWell is a ParentDataWidget with no Flex to talk to.
        if (fits)
          Flexible(
            child: InkWell(
              onTap: onOpenWeek,
              borderRadius: BorderRadius.circular(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 180),
                child: art,
              ),
            ),
          )
        else
          InkWell(
            onTap: onOpenWeek,
            borderRadius: BorderRadius.circular(20),
            child: art,
          ),
        const SizedBox(height: 6),
        // The three doors stay one row at every text size, including 200%.
        // They used to stack into full-width rows past 130%, which is where the
        // extra screen at 200% came from: the woman who needs the large text is
        // the one least able to go looking for the counter. The label wraps to
        // a second line instead, and the row is allowed to be taller than the
        // old one - what it is never allowed to be is off the screen.
        IntrinsicHeight(
          child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                      padding: EdgeInsets.symmetric(
                        vertical: big ? 12 : 14,
                        horizontal: 6,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.primary.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(tool.$1, color: scheme.primary, size: 22),
                          const SizedBox(height: 6),
                          // Two lines, wrapped at a space: a label is never cut
                          // with an ellipsis, and a word is never broken in the
                          // middle, which is what makes an Arabic label read as
                          // a phrase rather than as two halves.
                          Text(
                            tool.$2,
                            textAlign: TextAlign.center,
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
        ),
        if (big) ...[
          const SizedBox(height: 10),
          // The sentence drops one step and moves under the doors at large
          // text. It is a description of the page; the three doors are things
          // she uses, and they are the part that has to stay above the fold.
          Text(copy.sentence, style: theme.textTheme.bodyMedium),
        ],
        const SizedBox(height: 4),
        // "All tools" and the safety door. The door is named and tinted: the
        // one page a woman opens at three in the morning must not be an
        // unlabelled glyph in the chrome, and it must be on the first screen at
        // 100% and at 200%. Side by side where they fit; at large text the door
        // takes its own row under "All tools".
        // "All tools" and the safety door, one under the other. Side by side
        // the door had to be squeezed into whatever width was left, and at
        // some text sizes that left it a column two characters wide - the
        // safety line wrapped a character per line. Its own row is a few
        // pixels taller and always reads.
        // The safety door first: it has to be on the screen at 100% without a
        // scroll, and "All tools" is navigation, which can wait one line lower.
        _callDoor(scheme, theme),
        TextButton(
          onPressed: onAllTools,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: const Size(0, 40),
            alignment: AlignmentDirectional.centerStart,
          ),
          child: Text(copy.allTools),
        ),
        ],
      );
      return _measuredWrap(column);
    });
  }

  /// The safety door: named, tinted, and never a bare icon.
  Widget _callDoor(ColorScheme scheme, ThemeData theme) => InkWell(
        onTap: onCall,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: scheme.error.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // A handset, not the shield: the app bar already carries the
              // shield as the way into the red-flag page, and two identical
              // shields on one screen are one shape doing two jobs. This chip
              // is the door that says when to call, so it says call.
              Icon(Icons.call_outlined, size: 18, color: scheme.error),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  copy.callLine,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
