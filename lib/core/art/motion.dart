import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Whether this reader has asked the system to stop things moving.
///
/// The setting lives in two places depending on where the app is read: the
/// platform's accessibility features carry it on a device, and the media query
/// carries it into a test. Either one saying yes is a yes, because the cost of
/// ignoring a woman who has turned motion off is nausea, and the cost of
/// stopping when she has not is a drawing that sits still.
bool prefersStillness(BuildContext context) {
  if (artMotionPausedForTests) return true;
  final media = MediaQuery.maybeDisableAnimationsOf(context);
  if (media != null) return media;
  return WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.disableAnimations;
}

/// Whether motion is switched off for this run because the process is a test.
///
/// A repeating animation and `pumpAndSettle` cannot both be right: the test
/// waits for the frame queue to empty and the animation never lets it. Rather
/// than make every test in the repo pump in fixed steps, the test harness sets
/// this once and every drawing holds its settled pose, which is the same code
/// path as a reader who has turned motion off. In the app nothing sets it, and
/// the assertions that motion exists are made against the painters directly, at
/// two points in the cycle, where the difference is measurable.
bool artMotionPausedForTests = false;

/// A drawing that moves, and stops when it should.
///
/// Everything animated in this app goes through here rather than through its
/// own controller, so there is one place that answers three questions:
///
/// * Is motion allowed at all? With reduce-motion on, the drawing holds the
///   pose it settles into and never ticks again. It is not a slower animation.
/// * Is this on screen? A controller inside a route that is covered keeps
///   ticking unless the ticker is muted, and a ticker that keeps ticking on a
///   phone in a dark bedroom is a battery drain for a picture nobody is looking
///   at. [TickerMode] handles the route; the lifecycle observer handles the app
///   going to the background, which a paused ticker does not cover.
/// * Is it repainting more than itself? The painter sits inside its own
///   repaint boundary, so a moving drawing never makes the text around it
///   rebuild.
///
/// The painter is rebuilt every frame with a single number, the position in the
/// cycle from 0 to 1. A drawing that needs two independent rhythms runs two
/// clocks at different periods rather than one clock and an offset, because a
/// phase offset that happens to line up is a coincidence that stops being one
/// the moment the period changes.
class DrawnArt extends StatefulWidget {
  const DrawnArt({
    super.key,
    required this.build,
    this.period = const Duration(seconds: 7),
    this.settle = 0.5,
    this.aspect,
    this.semanticsLabel,
  });

  /// Builds the painter for a point in the cycle.
  final CustomPainter Function(double t) build;

  /// One full cycle. Slow on purpose: a drawing that beats like a metronome
  /// reads as a loading spinner, and these are meant to read as breathing.
  final Duration period;

  /// Where the drawing rests when motion is off. Each drawing picks the pose
  /// that reads best as a still picture, which is not always the start of its
  /// cycle: the beat rests on the open heart, not on the empty one.
  final double settle;

  /// Width over height. Null means the drawing fills whatever it is given.
  final double? aspect;

  /// Said to a screen reader instead of nothing, because a picture that carries
  /// meaning and is never described is a picture half the readers cannot see.
  final String? semanticsLabel;

  @override
  State<DrawnArt> createState() => _DrawnArtState();
}

class _DrawnArtState extends State<DrawnArt>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: widget.period,
  );

  bool _still = false;
  bool _awake = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _apply(prefersStillness(context));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _awake = state == AppLifecycleState.resumed;
    _tick();
  }

  void _apply(bool still) {
    if (still == _still) {
      _tick();
      return;
    }
    _still = still;
    _tick();
  }

  void _tick() {
    if (_still || !_awake) {
      _clock.stop();
      // Held at the settled pose, not wherever the clock happened to be: a
      // frozen mid-frame is a drawing caught by surprise.
      if (_still) _clock.value = widget.settle;
      return;
    }
    if (!_clock.isAnimating) _clock.repeat();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget art = RepaintBoundary(
      child: AnimatedBuilder(
        animation: _clock,
        builder: (context, _) => CustomPaint(
          painter: widget.build(_still ? widget.settle : _clock.value),
          // The painter owns the whole box, so the paint fills it rather than
          // collapsing to the childless zero size CustomPaint defaults to.
          size: Size.infinite,
        ),
      ),
    );
    if (widget.aspect != null) {
      art = AspectRatio(aspectRatio: widget.aspect!, child: art);
    }
    final label = widget.semanticsLabel;
    if (label == null) return art;
    return Semantics(image: true, label: label, child: art);
  }
}

/// A drawing that does not move, for a screen she is reading.
///
/// The rule is not that every picture animates. It is that a picture moves only
/// where the movement says something the still picture cannot, and a paragraph
/// of reading is where it says nothing and costs attention.
class StillArt extends StatelessWidget {
  const StillArt({
    super.key,
    required this.painter,
    this.aspect,
    this.semanticsLabel,
  });

  final CustomPainter painter;
  final double? aspect;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    Widget art = RepaintBoundary(
      child: CustomPaint(painter: painter, size: Size.infinite),
    );
    if (aspect != null) art = AspectRatio(aspectRatio: aspect!, child: art);
    final label = semanticsLabel;
    if (label == null) return art;
    return Semantics(image: true, label: label, child: art);
  }
}

/// The two pulses a heartbeat is made of, as a number from 0 to 1.
///
/// Used by every drawing whose motion is a heart: the beat is a strong first
/// sound and a weaker second one, and a single sine would be a pulse monitor
/// rather than a heart. The two are gaussians so they leave the rest of the
/// cycle quiet, which is what makes the beat read as a beat.
double heartbeat(double t) {
  double pulse(double centre, double width) {
    var d = (t - centre).abs();
    if (d > 0.5) d = 1 - d;
    return math.exp(-(d * d) / (2 * width * width));
  }

  return (pulse(0.08, 0.030) + 0.55 * pulse(0.20, 0.038)).clamp(0.0, 1.0);
}

/// Where a drawing is composed, in drawing units.
///
/// Every figure below is laid out inside this box rather than inside whatever
/// the panel happens to be, because a panel is not a fixed shape: the same
/// drawing sits in a 190 high block on the home page and a 160 high one on a
/// calculator, on a 320 wide phone and a 430 wide one. Laid out against the
/// panel, the drawing stretches with it and the belly of the contraction timer
/// becomes a different shape on every phone. Laid out here, it is the same
/// drawing everywhere, centred, and the panel's own wash still fills the panel.
const Size artDesignBox = Size(320, 160);

/// Draws [draw] inside [artDesignBox], scaled to fit [size] and centred, with
/// everything outside the panel clipped away.
///
/// The clip is the other half of the point: a path that runs off the edge of a
/// panel should be cut by the panel, not drawn across the page behind it.
void paintInDesignBox(
  Canvas canvas,
  Size size,
  void Function(Canvas canvas, Size size) draw, {
  Size design = artDesignBox,
}) {
  final scale = math.min(size.width / design.width, size.height / design.height);
  canvas.save();
  canvas.clipRect(Offset.zero & size);
  canvas.translate(
    (size.width - design.width * scale) / 2,
    (size.height - design.height * scale) / 2,
  );
  canvas.scale(scale);
  draw(canvas, design);
  canvas.restore();
}
