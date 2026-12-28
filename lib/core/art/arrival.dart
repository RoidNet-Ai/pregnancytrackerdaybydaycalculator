import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'motion.dart';

/// A block that arrives as she reaches it, once, and then stays put.
///
/// The week page is a column of blocks, and a column that appears all at once
/// as a wall of text is the reason a page reads as a document rather than as
/// something drawn. This gives each block a short, quiet arrival: it fades up
/// and rises a few pixels over a little under half a second, and then it is
/// just the page.
///
/// Three rules it keeps, because motion on a page she is reading is a debt:
///
/// * It never moves text she is already reading. The block arrives before her
///   eyes get to it, which is why the trigger is first build inside a lazy
///   list rather than a scroll position: a block that is built is a block that
///   is about to be on screen.
/// * It plays once. A rebuild, a theme change, a language change and a
///   returning scroll do not replay it, because a page that keeps re-announcing
///   itself is a page that will not sit still.
/// * With reduce-motion on it does not move at all. Not slower, not subtler:
///   the block is simply there, on the first frame, at full opacity.
///
///   ArtArrival(child: TintBlock(...))
class ArtArrival extends StatefulWidget {
  const ArtArrival({
    super.key,
    required this.child,
    this.rise = 10,
    this.duration = const Duration(milliseconds: 420),
    this.delay = Duration.zero,
    this.callBlock = false,
  });

  final Widget child;

  /// How far the block rises, in logical pixels. Small on purpose: a block that
  /// travels far reads as an entrance, and an entrance is the one thing a
  /// reader at 2am does not need.
  final double rise;

  final Duration duration;

  /// Stagger, for a run of blocks that arrive together.
  final Duration delay;

  /// True for any block that tells her to call someone: a flag card, a
  /// three-am entry, anything with a phone number in it.
  ///
  /// Such a block never animates, and it does not animate because a reader
  /// remembers not to put it there: it is a property of the block, checked in
  /// [build], and a test proves the refusal. A sentence that says "call your
  /// maternity unit" is the one sentence on the page where a moving edge is
  /// not a nicety, and the rule has to survive the person who writes the page
  /// next.
  final bool callBlock;

  @override
  State<ArtArrival> createState() => _ArtArrivalState();
}

class _ArtArrivalState extends State<ArtArrival>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  Timer? _delay;

  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _curve =
      CurvedAnimation(parent: _clock, curve: Curves.easeOutCubic);

  bool _started = false;

  // The doc below promises a returning scroll does not replay the arrival, and
  // a lazy list would break that promise by throwing this State away when the
  // block leaves the viewport. Keeping it alive is what makes the promise true.
  @override
  bool get wantKeepAlive => true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (widget.callBlock) {
      _clock.value = 1;
      return;
    }
    // Read once, on the first frame that has a context: a reader who turns
    // motion off while the page is open gets the rest of the page still.
    if (prefersStillness(context)) {
      _clock.value = 1;
    } else if (widget.delay == Duration.zero) {
      _clock.forward();
    } else {
      _delay = Timer(widget.delay, () {
        if (mounted) _clock.forward();
      });
    }
  }

  @override
  void dispose() {
    _delay?.cancel();
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    // A call block is not faded, not risen, not wrapped: it is the plain
    // child, so there is no transition left to be wrong about.
    if (widget.callBlock) return widget.child;
    // In pixels, not in fractions of the block: a SlideTransition's offset is a
    // share of the child's own size, so the same number moved a tall block
    // three times as far as a short one and the page read as uneven for a
    // reason nobody could name. Ten means ten dp on every block.
    return FadeTransition(
      opacity: _curve,
      child: AnimatedBuilder(
        animation: _curve,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, widget.rise * (1 - _curve.value)),
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}
