import 'package:material_ui/material_ui.dart';

import 'motion.dart';

/// One saved check, reduced to what this drawing needs: when it was taken, and
/// which lane its band belongs in.
///
/// The drawing takes this rather than the app's record type on purpose. Core
/// does not import a feature, and - more useful than that - the page and the
/// harness both have to do the same mapping to get here, so the mapping is the
/// thing that gets tested rather than assumed.
class MoodMark {
  const MoodMark({required this.at, required this.lane});

  final DateTime at;

  /// 0 nothing asked of her that day, 1 speak to someone soon, 2 today.
  final int lane;
}

/// The band the app computed, as a lane.
///
/// Keyed by the band's own name because that is already the app's stable
/// identifier for it: the store writes `band.name` to disk and reads it back,
/// so these three strings outlive any refactor that touches the enum.
int moodLaneFor(String band) => switch (band) {
      'soon' => 1,
      'today' => 2,
      _ => 0,
    };

/// Her saved mood checks as marks in three lanes, one mark per check.
///
/// What this draws, and what it refuses to draw
/// ---------------------------------------------
/// A saved check in the app is a record with a date, which check she took, a
/// total, a band, and whether the harm question was answered. The total is **not one
/// quantity**: the two-week and six-week checks ask six questions scored 0-3
/// (0 to 18, edges at 6 and 12) and the daily check asks three (0 to 9, edges
/// at 3 and 6). A total of 7 is "speak to someone in the next few days" on the
/// six-question check and "speak to someone today" on the daily one, so a line
/// across her checks would put two different urgencies at the same height and
/// the distance between two marks would mean nothing.
///
/// The lanes carry no words, and that is a decision rather than a gap. A faint
/// label like "today" beside a mark is a bigger disclosure than an unlabelled
/// dot: it says in plain language that she answered in the top lane, to anyone
/// glancing at the phone. The dot is legible only to someone who already knows
/// what the lanes mean, and the only person who knows is the one who took the
/// check and was told. Legibility and privacy point the same way here.
///
/// The band is the only thing that means the same across all three checks,
/// because the app computes it from the edges of the instrument she actually
/// took. So the band is the vertical position, the date is the horizontal one,
/// and nothing joins the marks: the gaps are gaps in her record, and a line
/// would invent a continuity she never gave.
///
/// No glyph for harm
/// -----------------
/// A record whose harm answer was above "not at all" comes back with band
/// `today` whatever its total says, so it is already in the top lane. It gets
/// no distinct mark here, on purpose: this drawing sits on a screen a partner
/// or a mother can glance at over her shoulder, and a shape that says "she
/// answered yes to that question" is a disclosure she did not choose. The
/// result screen says it in words, where she is the only one reading.
class MoodLine extends StatefulWidget {
  const MoodLine({
    super.key,
    required this.marks,
    required this.rtl,
    this.semanticsLabel,
  });

  /// Her saved checks, as marks. Any order; the drawing sorts by date.
  final List<MoodMark> marks;

  /// Oldest on the right.
  final bool rtl;

  final String? semanticsLabel;

  /// Where a check sits across the width. The oldest is at one edge and the
  /// newest at the other; a single check sits at the newest edge, because a
  /// mark in the middle of an empty line reads as a position she does not have.
  static double xOf({
    required DateTime at,
    required DateTime oldest,
    required DateTime newest,
    required double width,
    required bool rtl,
  }) {
    final span = newest.difference(oldest).inMinutes;
    // One check has no span to sit in: an edge would claim a position in time
    // she has not got, so it sits in the middle of the line instead.
    if (span <= 0) return width / 2;
    final along = at.difference(oldest).inMinutes / span;
    final t = along.clamp(0.0, 1.0);
    return rtl ? width * (1 - t) : width * t;
  }

  @override
  State<MoodLine> createState() => _MoodLineState();
}

class _MoodLineState extends State<MoodLine> with SingleTickerProviderStateMixin {
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void initState() {
    super.initState();
    _clock.addListener(() => setState(() {}));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Read once, on the first frame with a context: a reader who turns motion
    // off while the screen is open gets the rest of it still.
    if (prefersStillness(context)) {
      _clock.value = 1;
    } else if (_clock.isDismissed) {
      _clock.forward();
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return StillArt(
      painter: MoodLinePainter(
        marks: widget.marks,
        rtl: widget.rtl,
        t: _clock.value,
        primary: scheme.primary,
        guide: scheme.outlineVariant,
      ),
      aspect: 320 / 72,
      semanticsLabel: widget.semanticsLabel,
    );
  }
}

class MoodLinePainter extends CustomPainter {
  MoodLinePainter({
    required this.marks,
    required this.rtl,
    required this.t,
    required this.primary,
    required this.guide,
  });

  final List<MoodMark> marks;
  final bool rtl;

  /// 0 to 1 across the entrance. The marks arrive one after another and then
  /// hold; nothing here moves once it has arrived.
  final double t;

  final Color primary;
  final Color guide;

  static const double _radius = 3.4;

  @override
  void paint(Canvas canvas, Size size) {
    if (marks.isEmpty) return;
    final laneHeight = size.height / 3;

    // Three faint lanes, so a single mark has somewhere to be. No ticks and no
    // numbers: the words on the page say what the lanes mean.
    final lane = Paint()
      ..color = guide.withValues(alpha: 0.55)
      ..strokeWidth = 1;
    for (var i = 0; i < 3; i++) {
      final y = size.height - laneHeight * (i + 0.5);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), lane);
    }

    // A mark on the edge would be drawn half off the drawing, so the line of
    // travel is inset by one mark at each end.
    final inset = _radius + 1;

    final sorted = [...marks]..sort((a, b) => a.at.compareTo(b.at));
    final oldest = sorted.first.at;
    final newest = sorted.last.at;
    final dot = Paint()..color = primary;

    for (var i = 0; i < sorted.length; i++) {
      final record = sorted[i];
      // Staggered by position in the list, and capped so a long record does
      // not take longer than the entrance to draw itself.
      final start = (i * 0.05).clamp(0.0, 0.55);
      final arrive = ((t - start) / 0.45).clamp(0.0, 1.0);
      if (arrive <= 0) continue;
      final x = inset +
          MoodLine.xOf(
            at: record.at,
            oldest: oldest,
            newest: newest,
            width: size.width - 2 * inset,
            rtl: rtl,
          );
      final lane = record.lane.clamp(0, 2);
      final y = size.height - laneHeight * (lane + 0.5);
      // The last check is drawn a little larger: it is the one the page prints
      // underneath in words, so this repeats something the app already says
      // rather than adding a fact of its own.
      final markSize = (i == sorted.length - 1 ? _radius * 1.35 : _radius) *
          (0.6 + 0.4 * arrive);
      final at = Offset(x, y + (1 - arrive) * 2);
      canvas.drawCircle(
          at, markSize + 2.2, dot..color = primary.withValues(alpha: 0.16 * arrive));
      canvas.drawCircle(at, markSize, dot..color = primary.withValues(alpha: arrive));
    }
  }

  @override
  bool shouldRepaint(MoodLinePainter old) =>
      old.t != t || old.marks != marks || old.rtl != rtl || old.primary != primary;
}
