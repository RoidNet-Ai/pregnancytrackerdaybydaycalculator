import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../l10n/digits.dart';
import 'motion.dart';

/// One stretch of counting: when she started the session, and when she stopped.
///
/// The app records a session as the moment it ended plus how many minutes it
/// ran, so a span is the honest shape of what it holds. It is deliberately not
/// a list of taps: the app does not store taps, and a drawing that implies them
/// would be inventing data.
class CountSpan {
  const CountSpan({required this.start, required this.end});

  final DateTime start;
  final DateTime end;
}

/// Her day, drawn as a day.
///
/// A semicircle from midnight to midnight, with the night hours darker than the
/// daylight ones and dawn and dusk marked where they fall. Every session she
/// recorded is a thick arc along it, from the minute she started to the minute
/// she stopped, so a session reads as a stretch of time rather than as a tick
/// on a scale. A dot sits at the current time.
///
/// Nothing here is invented: the arcs are the sessions the history list already
/// holds, the ends are labelled with her real first and last minute, and the
/// space between arcs is the time she was not counting. It is a day because she
/// thinks in days, not because a chart needed a shape.
class KickTrail extends StatefulWidget {
  const KickTrail({
    super.key,
    required this.sessions,
    required this.rtl,
    required this.emptyLabel,
    this.promptLabel,
    required this.daylight,
    this.now,
    this.semanticsLabel,
  });

  /// Today's sessions, oldest first.
  final List<CountSpan> sessions;

  /// Whether the day runs right to left, with midnight on the right.
  final bool rtl;

  /// Said instead of the day's arcs when she has not counted at all today. It
  /// is drawn inside the arc rather than set in a box, because the first
  /// morning she opens this is the state she sees.
  final String emptyLabel;

  /// The warm tone of the daylight hours of the arc.
  final Color daylight;

  /// The line under [emptyLabel] that says the drawing itself is the control.
  /// The day is the button: there is no button under it, so the words are part
  /// of the arc rather than a caption on a separate control.
  final String? promptLabel;

  /// The minute the moving dot sits on. Null means now, at build time.
  final DateTime? now;

  /// The sentence a screen reader says instead of the drawing.
  ///
  /// Built from the same sessions the arcs are built from, so it cannot drift
  /// from what is on the screen: the count, her first and last minute, and the
  /// longest session. The words belong to the screen, which is why this is a
  /// function and not a string.
  final String Function(int sessions, DateTime first, DateTime last, int longestMinutes)?
      semanticsLabel;

  @override
  State<KickTrail> createState() => _KickTrailState();
}

class _KickTrailState extends State<KickTrail> with TickerProviderStateMixin {
  static const Duration _step = Duration(milliseconds: 40);

  late final AnimationController _clock = AnimationController(vsync: this);

  /// The empty day breathes at the point where she would start counting. One
  /// slow breath, not a flashing target: it says where the control is without
  /// asking her to hurry.
  late final AnimationController _breath =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2400));

  bool _still = false;
  bool _played = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = prefersStillness(context);
    _still = still;
    if (still) {
      _clock.value = 1;
      return;
    }
    if (widget.sessions.isEmpty) _breath.repeat(reverse: true);
    if (_played) return;
    _played = true;
    final n = widget.sessions.length.clamp(1, 24);
    _clock.duration = _step * n;
    _clock.forward(from: 0);
  }

  @override
  void didUpdateWidget(KickTrail old) {
    super.didUpdateWidget(old);
    // A finished session adds an arc. Nothing else moves: the new one is simply
    // there, because a screen she taps twenty times a night must not flinch.
    if (widget.sessions.length != old.sessions.length) {
      _clock.value = 1;
      if (widget.sessions.isEmpty && !_still && !_breath.isAnimating) {
        _breath.repeat(reverse: true);
      } else if (widget.sessions.isNotEmpty && _breath.isAnimating) {
        _breath.stop();
      }
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    _breath.dispose();
    super.dispose();
  }

  /// The shape, said out loud: what the drawing holds, from the drawing's own
  /// data. A reader who cannot see the arcs gets the same facts they carry.
  String? _semantics() {
    final build = widget.semanticsLabel;
    if (build == null) return null;
    final sessions = widget.sessions;
    if (sessions.isEmpty) return widget.emptyLabel;
    final first = sessions.first.start;
    final last = sessions.map((s) => s.end).reduce((a, b) => a.isAfter(b) ? a : b);
    final longest = sessions
        .map((s) => s.end.difference(s.start).inMinutes)
        .reduce((a, b) => a > b ? a : b);
    return build(sessions.length, first, last, longest);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final axisStyle = Theme.of(context).textTheme.labelSmall ?? const TextStyle();
    final label = _semantics();
    Widget art = RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_clock, _breath]),
        builder: (context, _) => CustomPaint(
          painter: KickTrailPainter(
            sessions: widget.sessions,
            rtl: widget.rtl,
            emptyLabel: widget.emptyLabel,
            promptLabel: widget.promptLabel,
            breath: _still ? 0.5 : _breath.value,
            now: widget.now ?? DateTime.now(),
            primary: scheme.primary,
            daylight: widget.daylight,
            faint: scheme.outlineVariant,
            ink: scheme.onSurfaceVariant,
            surface: scheme.surface,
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
    required this.sessions,
    required this.rtl,
    required this.emptyLabel,
    this.promptLabel,
    this.breath = 0.5,
    required this.now,
    required this.primary,
    required this.daylight,
    required this.faint,
    required this.ink,
    required this.surface,
    required this.axisStyle,
    required this.shown,
  });

  final List<CountSpan> sessions;
  final bool rtl;
  final String emptyLabel;
  final String? promptLabel;

  /// The empty day's slow breath, 0 to 1.
  final double breath;

  final DateTime now;
  final Color primary;

  /// The warm tone of the daylight hours. Handed in so the drawing takes the
  /// app's palette rather than inventing one.
  final Color daylight;
  final Color faint;
  final Color ink;
  final Color surface;
  final TextStyle axisStyle;

  /// How much of the arrival has played, 0 to 1.
  final double shown;

  static const Size _design = Size(320, 176);

  /// The narrowest a session arc is drawn, in radians. At the radius used here
  /// a minute of the day is about 0.0013 radians, so a two-minute session would
  /// be a hairline; 0.02 is roughly nine minutes of arc and stays visible.
  static const double minArcAngle = 0.02;

  /// The day itself: a thin band, because a session is drawn thicker than the
  /// day it sits on. The swelling is what makes a session read as a stretch of
  /// the day rather than a change of tone in one stroke.
  static const double _bandWidth = 9;
  static const double _radius = 130;
  static const Offset _centre = Offset(160, 154);
  /// How thick a session bar is across the day, against a band of
  /// [_bandWidth]: thick enough to stand proud of the day, thin enough that a
  /// short session is a bar rather than a disc.
  static const double _sessionWidth = 15;

  /// Dawn and dusk, in hours. The shading between them is the daylight.
  static const double dawnHour = 6;
  static const double duskHour = 18;

  /// Where an hour of the day sits on the arc, in the drawing's own
  /// coordinates: 0 at midnight on the left, 12 at noon on the top, 24 at
  /// midnight on the right. Arabic is the same drawing seen in a mirror, which
  /// the painter does with a canvas transform rather than with a second set of
  /// angles - one set of numbers, one shape, two directions.
  static double angleForHour(double hour) {
    final f = (hour / 24).clamp(0.0, 1.0);
    return math.pi * (1 + f);
  }

  static Offset pointForAngle(double angle, {double radius = _radius}) =>
      Offset(_centre.dx + radius * math.cos(angle), _centre.dy + radius * math.sin(angle));

  static double _hourOf(DateTime t) => t.hour + t.minute / 60 + t.second / 3600;

  /// The arc of one session, widened to [minArcAngle] if it is shorter than
  /// that. Widening happens at the end of the session, so the minute she
  /// stopped counting stays exactly where it belongs.
  static ({double start, double end}) arcFor(CountSpan s) {
    var a0 = angleForHour(_hourOf(s.start));
    var a1 = angleForHour(_hourOf(s.end));
    if (a1 < a0) {
      // A session that ends after midnight is not drawn across the ends; it
      // stops at the day it belongs to.
      a1 = a0;
    }
    if ((a1 - a0) < minArcAngle) {
      // Widened at the start, so the minute she stopped counting - the one the
      // app actually recorded - stays exactly where it belongs.
      a0 = a1 - minArcAngle;
    }
    return (start: a0, end: a1);
  }

  @override
  void paint(Canvas canvas, Size size) {
    paintInDesignBox(canvas, size, _paint, design: _design);
  }

  void _paint(Canvas canvas, Size design) {
    // Arabic is the same day seen in a mirror: midnight on the right, the hours
    // running the other way. A transform, not a second geometry.
    canvas.save();
    if (rtl) {
      canvas.translate(design.width, 0);
      canvas.scale(-1, 1);
    }
    _paintDay(canvas, design);
    canvas.restore();
    // The axis is the day, so its ends are midnight twice and noon is named at
    // the top. The session times are not on the axis: an axis cannot say
    // "from", and 07:12 beside the left end read as the day starting there.
    // They belong in the sentence under the drawing, which can.
    _axis(canvas, design);
    if (sessions.isEmpty) {
      // An empty day is still a day: the arc is drawn, the point where she
      // would start counting breathes, and the prompt is set inside the arc
      // rather than floating in a blank card.
      _emptyWords(canvas, design);
    }
  }

  void _paintDay(Canvas canvas, Size design) {
    // The arc carries a temperature: warm through the daylight, the app's own
    // mint at night. Two colours, both in the palette, so the arc reads as a day
    // before a single label is read. The change is the mark - dawn and dusk are
    // not labelled, because the app does not know when the sun rose today and a
    // tick at 06:00 would be claiming it does.
    final night = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _bandWidth
      ..strokeCap = StrokeCap.butt
      ..color = Color.alphaBlend(Colors.black.withValues(alpha: 0.22), primary)
          .withValues(alpha: 0.34);
    final day = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _bandWidth
      ..strokeCap = StrokeCap.butt
      ..color = daylight.withValues(alpha: 0.52);

    // Three arcs laid side by side, never over each other: night from midnight
    // to dawn, the daylight between them, night again from dusk to midnight.
    // Painting the daylight over the night tone instead would only mute it.
    final rect = Rect.fromCircle(center: _centre, radius: _radius);
    final dawn = angleForHour(dawnHour);
    final dusk = angleForHour(duskHour);
    canvas.drawArc(rect, angleForHour(0), dawn - angleForHour(0), false, night);
    canvas.drawArc(rect, dawn, dusk - dawn, false, day);
    canvas.drawArc(rect, dusk, angleForHour(24) - dusk, false, night);

    // Her sessions, as stretches of the day.
    final arcs = sessions.map(arcFor).toList();
    final visible = (shown * arcs.length).ceil().clamp(0, arcs.length);
    // A session is a bar laid along the day, tangent to it at its own middle:
    // a short rounded rectangle reads as a stretch of time even when it is
    // short, where a circle reads as a point - and the current time is the
    // point, so the two can never be confused.
    final sessionPaint = Paint()..color = primary;
    for (var i = 0; i < visible; i++) {
      final a = arcs[i];
      final mid = (a.start + a.end) / 2;
      final length = math.max((a.end - a.start).abs() * _radius, 18.0);
      final centre = pointForAngle(mid);
      canvas.save();
      canvas.translate(centre.dx, centre.dy);
      canvas.rotate(mid + math.pi / 2);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: length, height: _sessionWidth),
          const Radius.circular(3),
        ),
        sessionPaint,
      );
      canvas.restore();
    }

    // Now, as a bead on the arc: dark with a light rim, so the mark that moves
    // cannot be mistaken for a session. Drawn inside the mirror so it sits on
    // the mirrored arc, and once only - a second call outside the mirror drew
    // it at the other end of an Arabic day.
    _nowMark(canvas, breath: sessions.isEmpty ? breath : 0);

  }

  void _nowMark(Canvas canvas, {required double breath}) {
    final nowAngle = angleForHour(_hourOf(now));
    final p = pointForAngle(nowAngle);
    if (breath > 0) {
      canvas.drawCircle(
        p,
        9 + 7 * breath,
        Paint()..color = primary.withValues(alpha: 0.22 * (1 - breath)),
      );
    }
    canvas.drawCircle(p, 8, Paint()..color = surface);
    canvas.drawCircle(p, 6, Paint()..color = ink);
  }

  /// The ends of the day and its middle: midnight, noon, midnight.
  ///
  /// Both ends are midnight because the day is twenty-four hours, whichever
  /// way it runs. Naming noon at the top is what makes that readable without a
  /// number on every hour.
  void _axis(Canvas canvas, Size design) {
    final style = axisStyle.copyWith(
      color: ink.withValues(alpha: 0.85),
      fontSize: 11,
      fontWeight: FontWeight.w500,
    );
    TextPainter lay(String text) => TextPainter(
          text: TextSpan(text: text, style: style),
          textDirection: TextDirection.ltr,
        )..layout();

    final midnight = lay(clock(DateTime(2000, 1, 1)));
    midnight.paint(canvas, Offset(10, design.height - 15));
    midnight.paint(canvas, Offset(design.width - 10 - midnight.width, design.height - 15));

    final noon = lay(clock(DateTime(2000, 1, 1, 12)));
    noon.paint(canvas, Offset((design.width - noon.width) / 2, _centre.dy - _radius - 22));
  }

  /// The empty day's words, inside the arc: what is true (nothing counted
  /// today) and what to do about it (the day is the control).
  void _emptyWords(Canvas canvas, Size design) {
    final dir = rtl ? TextDirection.rtl : TextDirection.ltr;
    var y = _centre.dy - 84;
    void line(String text, TextStyle style) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style),
        textAlign: TextAlign.center,
        textDirection: dir,
      )..layout(maxWidth: design.width - 120);
      painter.paint(canvas, Offset((design.width - painter.width) / 2, y));
      y += painter.height + 6;
    }

    line(emptyLabel, axisStyle.copyWith(color: ink.withValues(alpha: 0.85), fontSize: 13));
    final prompt = promptLabel;
    if (prompt != null) {
      line(
        prompt,
        axisStyle.copyWith(color: primary, fontSize: 13, fontWeight: FontWeight.w700),
      );
    }
  }

  /// A minute of her day, written the way the arc's ends are written. Public so
  /// the screen reader sentence and the drawing can never disagree.
  ///
  /// [spoken] drops the directional isolate: it is there to stop a right-to-left
  /// line reversing the minute on the canvas, and in a spoken sentence it is an
  /// invisible character with nothing to fix.
  static String clock(DateTime t, {bool spoken = false}) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    // Latin digits in both languages: the app keeps Arabic-Indic digits out of
    // its own code entirely (owner_rules_guard_test), so the clock is written
    // as 22:15 in Arabic too. The isolate is still needed there, because a
    // number in a right-to-left line lays its hour and minute out as two runs
    // and comes out with the minute reversed.
    return spoken ? '$h:$m' : ltrRun('$h:$m');
  }

  @override
  bool shouldRepaint(KickTrailPainter old) =>
      old.shown != shown ||
      old.sessions != sessions ||
      old.rtl != rtl ||
      old.emptyLabel != emptyLabel ||
      old.promptLabel != promptLabel ||
      old.breath != breath ||
      old.now != now ||
      old.primary != primary ||
      old.daylight != daylight ||
      old.faint != faint ||
      old.ink != ink ||
      old.surface != surface ||
      old.axisStyle != axisStyle;
}
