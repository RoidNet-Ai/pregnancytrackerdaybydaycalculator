import 'package:material_ui/material_ui.dart';

import '../l10n/digits.dart';
import 'motion.dart';

/// The shape of a day of kicks, drawn from the times she recorded.
///
/// Not a chart. There is no average, no projection, and no mark anywhere she
/// did not tap: a tick sits at the minute she tapped, on one line of time that
/// runs from her first recorded kick of the day to her last. The gaps are hers
/// too, which is the part that makes it worth looking at - she sees the shape
/// of her own evening rather than a number.
///
/// Ticks rather than dots joined by a line: at a real phone width, kicks forty
/// seconds apart collapse into one blob, and a blob says "one kick" about five.
class KickTrail extends StatefulWidget {
  const KickTrail({
    super.key,
    required this.kicks,
    required this.rtl,
    required this.emptyLabel,
    this.semanticsLabel,
  });

  /// Recorded kick times for the day, in the order they happened.
  final List<DateTime> kicks;

  /// Whether the axis runs right to left, with her first kick on the right.
  final bool rtl;

  /// Said instead of a trail when she has recorded one kick or none, because
  /// one point is not a line and a second end would have to be invented.
  final String emptyLabel;

  final String? semanticsLabel;

  @override
  State<KickTrail> createState() => _KickTrailState();
}

class _KickTrailState extends State<KickTrail> with SingleTickerProviderStateMixin {
  static const Duration _step = Duration(milliseconds: 40);

  late final AnimationController _clock = AnimationController(vsync: this);

  bool _still = false;
  bool _played = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = prefersStillness(context);
    _still = still;
    if (still) {
      // The settled pose, at once: every tick present, nothing to wait for.
      _clock.value = 1;
      return;
    }
    if (_played) return;
    _played = true;
    final n = widget.kicks.length.clamp(2, 24);
    _clock.duration = _step * n;
    _clock.forward(from: 0);
  }

  @override
  void didUpdateWidget(KickTrail old) {
    super.didUpdateWidget(old);
    // A tap adds a tick. Nothing else moves: the new one is simply there.
    if (widget.kicks.length != old.kicks.length) _clock.value = 1;
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // The app's own type, so the axis numbers are the same digits in the same
    // font as the rest of the screen rather than whatever the platform falls
    // back to.
    final axisStyle = Theme.of(context).textTheme.labelSmall ?? const TextStyle();
    final label = widget.semanticsLabel;
    Widget art = RepaintBoundary(
      child: AnimatedBuilder(
        animation: _clock,
        builder: (context, _) => CustomPaint(
          painter: KickTrailPainter(
            kicks: widget.kicks,
            rtl: widget.rtl,
            emptyLabel: widget.emptyLabel,
            primary: scheme.primary,
            faint: scheme.outlineVariant,
            ink: scheme.onSurfaceVariant,
            axisStyle: axisStyle,
            shown: _still ? 1 : _clock.value,
          ),
          size: Size.infinite,
        ),
      ),
    );
    if (label == null) return art;
    return Semantics(image: true, label: label, child: art);
  }
}

class KickTrailPainter extends CustomPainter {
  KickTrailPainter({
    required this.kicks,
    required this.rtl,
    required this.emptyLabel,
    required this.primary,
    required this.faint,
    required this.ink,
    required this.axisStyle,
    required this.shown,
  });

  final List<DateTime> kicks;
  final bool rtl;
  final String emptyLabel;
  final Color primary;
  final Color faint;
  final Color ink;

  /// The type the axis numbers are set in.
  final TextStyle axisStyle;

  /// How much of the arrival has played, 0 to 1.
  final double shown;

  static const double _designWidth = 320;
  static const double _designHeight = 72;

  @override
  void paint(Canvas canvas, Size size) {
    paintInDesignBox(canvas, size, _paint, design: const Size(_designWidth, _designHeight));
  }

  void _paint(Canvas canvas, Size design) {
    if (kicks.length < 2) {
      _words(canvas, design, emptyLabel, ink.withValues(alpha: 0.85), 13, TextAlign.center);
      return;
    }
    const left = 14.0;
    final right = design.width - 14;
    const baseY = 42.0;

    final first = kicks.first;
    final last = kicks.last;
    final spanMinutes = last.difference(first).inSeconds / 60;
    // A day with every kick inside one minute still has to draw something
    // honest: the ticks sit on top of each other, which is what happened.
    final span = spanMinutes <= 0 ? 1.0 : spanMinutes;

    double xFor(DateTime t) {
      final m = t.difference(first).inSeconds / 60;
      final f = (m / span).clamp(0.0, 1.0);
      return rtl ? right - (right - left) * f : left + (right - left) * f;
    }

    canvas.drawLine(
      Offset(left, baseY),
      Offset(right, baseY),
      Paint()
        ..color = faint.withValues(alpha: 0.45)
        ..strokeWidth = 1,
    );

    final visible = (shown * kicks.length).ceil().clamp(0, kicks.length);
    // Two points wide, not three: at a real phone width the ticks inside one
    // burst sit three or four points apart, and at three wide they merge into
    // the single block the dots made.
    final tick = Paint()
      ..color = primary
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < visible; i++) {
      final x = xFor(kicks[i]);
      canvas.drawLine(Offset(x, baseY - 14), Offset(x, baseY), tick);
    }

    // The ends are what the axis means. In Arabic they are in Arabic-Indic
    // digits, the same as every other number on the screen, and they are laid
    // out from the reading edge inwards so the two cannot collide.
    final start = _clock(kicks.first);
    final end = _clock(kicks.last);
    _edge(canvas, design, start, atStart: true);
    _edge(canvas, design, end, atStart: false);
  }

  /// One end of the axis. [atStart] means the end the axis begins at, which is
  /// the right in Arabic, so the labels hang off the reading edges and cannot
  /// run off the panel or into each other however wide the digits get.
  void _edge(Canvas canvas, Size design, String text, {required bool atStart}) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: axisStyle.copyWith(
          color: ink.withValues(alpha: 0.9),
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final axisStart = rtl ? design.width - 14 : 14.0;
    final axisEnd = rtl ? 14.0 : design.width - 14;
    // At the axis start the label grows away from that edge; at the other end
    // it is pulled back so it finishes on the edge.
    final dx = atStart
        ? (rtl ? axisStart - painter.width : axisStart)
        : (rtl ? axisEnd : axisEnd - painter.width);
    painter.paint(canvas, Offset(dx, 50));
  }

  void _words(Canvas canvas, Size design, String text, Color colour, double size, TextAlign align) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: axisStyle.copyWith(color: colour, fontSize: size),
      ),
      textAlign: align,
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
    )..layout(maxWidth: design.width - 24);
    painter.paint(canvas, Offset((design.width - painter.width) / 2, (design.height - painter.height) / 2));
  }

  String _clock(DateTime t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    // Latin digits in both languages: the app keeps Arabic-Indic digits out of
    // its own code entirely (owner_rules_guard_test), so the clock is written
    // as 22:15 in Arabic too. The isolate is still needed there, because a
    // number in a right-to-left line lays its hour and minute out as two runs
    // and comes out with the minute reversed.
    return ltrRun('$h:$m');
  }

  @override
  bool shouldRepaint(KickTrailPainter old) =>
      old.shown != shown ||
      old.kicks != kicks ||
      old.rtl != rtl ||
      old.emptyLabel != emptyLabel ||
      old.primary != primary ||
      old.faint != faint ||
      old.ink != ink ||
      old.axisStyle != axisStyle;
}
