import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'motion.dart';

/// The small drawings: one per screen, each of a thing that is actually on that
/// screen. None of them is decoration and none of them is a generic shape
/// tinted forty times.
///
/// The rules they share, so a page made of them reads as one hand:
/// * every drawing sits on the section's own wash rather than on white, so the
///   page has weather instead of a box;
/// * the section colour is the drawing's ink and the subject keeps its own
///   colour, so the drawing belongs to the section without turning into it;
/// * one thing moves, slowly, and only where the movement says something.

/// The ground every small drawing sits on: the section's colour, strongest at
/// the top left and gone by the foot.
void _wash(Canvas canvas, Size size, Color primary, {double corner = 0.10}) {
  final rect = Offset.zero & size;
  final s = math.min(size.width, size.height);
  canvas.drawRRect(
    RRect.fromRectAndRadius(rect, Radius.circular(s * corner)),
    Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          primary.withValues(alpha: 0.15),
          primary.withValues(alpha: 0.02),
        ],
      ).createShader(rect),
  );
}

/// A heart, centred on [c], [w] wide.
///
/// Drawn rather than typed, because a heart glyph depends on the font and this
/// one has to look the same in Arabic and in English.
Path _heart(Offset c, double w) {
  final h = w * 0.92;
  return Path()
    ..moveTo(c.dx, c.dy + h * 0.42)
    ..cubicTo(c.dx - w * 0.62, c.dy - h * 0.02, c.dx - w * 0.34, c.dy - h * 0.52, c.dx, c.dy - h * 0.16)
    ..cubicTo(c.dx + w * 0.34, c.dy - h * 0.52, c.dx + w * 0.62, c.dy - h * 0.02, c.dx, c.dy + h * 0.42)
    ..close();
}

/// Home: the forty-two weeks as a path that rises, with the week she is in
/// marked. The path is the pregnancy, not a progress bar: it climbs, it bends,
/// and the marker is a foot on it.
class JourneyFigure extends CustomPainter {
  const JourneyFigure({
    required this.t,
    required this.week,
    required this.primary,
    required this.surface,
  });

  final double t;
  final int week;
  final Color primary;
  final Color surface;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    _wash(canvas, canvasSize, primary);
    paintInDesignBox(canvas, canvasSize, _draw);
  }

  void _draw(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final w = size.width;
    final h = size.height;
    final breathe = 0.5 + 0.5 * math.sin(t * 2 * math.pi);

    // A road over two hills, with the sun going down behind them, instead of a
    // line of dots. The dots were the whole drawing once, and a line of dots
    // tapering to nothing reads as a carrot on a screen somebody judges in one
    // look. A journey needs somewhere to be.

    // The sun, low on the right, with rays that breathe slowly.
    final sun = Offset(w * 0.845, h * 0.235);
    final sunR = s * 0.072;
    canvas.drawCircle(sun, sunR * 1.42, Paint()..color = primary.withValues(alpha: 0.10));
    for (var i = 0; i < 6; i++) {
      final a = i * math.pi / 3 + t * 0.12;
      final len = sunR * (1.34 + 0.14 * breathe);
      canvas.drawLine(
        sun + Offset(math.cos(a), math.sin(a)) * sunR * 1.22,
        sun + Offset(math.cos(a), math.sin(a)) * len,
        Paint()
          ..strokeWidth = s * 0.008
          ..strokeCap = StrokeCap.round
          ..color = primary.withValues(alpha: 0.30),
      );
    }
    canvas.drawCircle(sun, sunR, Paint()..color = primary.withValues(alpha: 0.78));

    // Two clouds, drifting a little, away from the sun so they never cover it.
    for (var i = 0; i < 2; i++) {
      final drift = math.sin(t * 2 * math.pi + i * 1.7) * w * 0.012;
      final c = Offset(w * (0.30 + i * 0.18) + drift, h * (0.19 + i * 0.11));
      final cloud = Paint()..color = Colors.white.withValues(alpha: 0.88);
      canvas.drawCircle(c, s * 0.042, cloud);
      canvas.drawCircle(c + Offset(s * 0.050, s * 0.008), s * 0.032, cloud);
      canvas.drawCircle(c + Offset(-s * 0.046, s * 0.010), s * 0.028, cloud);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(
              c.dx - s * 0.062, c.dy + s * 0.004, c.dx + s * 0.074, c.dy + s * 0.040),
          Radius.circular(s * 0.018),
        ),
        cloud,
      );
    }

    // The hills: two rounded backs, the far one paler, both meeting the panel's
    // foot so the drawing is a place rather than a background.
    final far = Path()
      ..moveTo(w * 0.26, h)
      ..cubicTo(w * 0.44, h * 0.60, w * 0.70, h * 0.52, w * 1.02, h * 0.66)
      ..lineTo(w * 1.02, h)
      ..close();
    canvas.drawPath(far, Paint()..color = primary.withValues(alpha: 0.10));
    final near = Path()
      ..moveTo(w * 0.42, h)
      ..cubicTo(w * 0.60, h * 0.74, w * 0.82, h * 0.70, w * 1.02, h * 0.80)
      ..lineTo(w * 1.02, h)
      ..close();
    canvas.drawPath(near, Paint()..color = primary.withValues(alpha: 0.16));

    // The road: a pale ribbon rising from the foot of the panel toward the far
    // hill, with lane marks on it, so the thing the dots sat on is visible as a
    // way rather than implied.
    final road = Path()
      ..moveTo(w * 0.10, h * 1.04)
      ..cubicTo(w * 0.34, h * 0.92, w * 0.52, h * 0.80, w * 0.74, h * 0.66)
      ..cubicTo(w * 0.84, h * 0.60, w * 0.92, h * 0.56, w * 0.99, h * 0.53);
    canvas.drawPath(
      road,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.070
        ..strokeCap = StrokeCap.round
        ..color = Colors.white.withValues(alpha: 0.85),
    );
    final metric = road.computeMetrics().first;
    for (var i = 0; i < 14; i++) {
      final at = metric.getTangentForOffset(metric.length * (i + 0.5) / 14);
      if (at == null) continue;
      canvas.drawLine(
        at.position - at.vector * s * 0.014,
        at.position + at.vector * s * 0.014,
        Paint()
          ..strokeWidth = s * 0.008
          ..strokeCap = StrokeCap.round
          ..color = primary.withValues(alpha: 0.22),
      );
    }

    // Where she is on it: the week out of forty-two, kept off the very ends so
    // the marker is never sliced by the panel's edge.
    final fraction = week.clamp(1, 42) / 42;
    final f = 0.06 + 0.88 * fraction;
    final here = metric.getTangentForOffset(metric.length * f);
    if (here != null) {
      final p = here.position;
      canvas.drawCircle(p, s * (0.052 + 0.014 * breathe),
          Paint()..color = primary.withValues(alpha: 0.18));
      canvas.drawCircle(p, s * 0.028, Paint()..color = primary);
      // A small flag on the spot, waving: the one mark that says "here", so the
      // marker is not just another dot on a road.
      final stemTop = p - Offset(0, s * 0.105);
      canvas.drawLine(
        p,
        stemTop,
        Paint()
          ..strokeWidth = s * 0.009
          ..strokeCap = StrokeCap.round
          ..color = primary.withValues(alpha: 0.85),
      );
      // A flag, not a note: a straight top edge, a square corner and a body
      // under it, waving from the far edge.
      final wave = math.sin(t * 2 * math.pi) * s * 0.008;
      final flag = Path()
        ..moveTo(stemTop.dx, stemTop.dy)
        ..lineTo(stemTop.dx + s * 0.070, stemTop.dy + s * 0.006 + wave)
        ..lineTo(stemTop.dx + s * 0.070, stemTop.dy + s * 0.052 + wave)
        ..lineTo(stemTop.dx, stemTop.dy + s * 0.046)
        ..close();
      canvas.drawPath(flag, Paint()..color = primary);
    }

    // A tree on the near hill and grass along the foot: two small things that
    // stop the hills reading as two pieces of paper.
    final treeBase = Offset(w * 0.94, h * 0.90);
    canvas.drawRect(
      Rect.fromLTRB(treeBase.dx - s * 0.008, treeBase.dy - s * 0.075,
          treeBase.dx + s * 0.008, treeBase.dy),
      Paint()..color = primary.withValues(alpha: 0.45),
    );
    canvas.drawCircle(Offset(treeBase.dx, treeBase.dy - s * 0.095), s * 0.045,
        Paint()..color = primary.withValues(alpha: 0.30));
    canvas.drawCircle(Offset(treeBase.dx - s * 0.026, treeBase.dy - s * 0.070),
        s * 0.030, Paint()..color = primary.withValues(alpha: 0.24));
    for (var i = 0; i < 7; i++) {
      final gx = w * (0.50 + i * 0.070);
      final gy = h * (0.955 + 0.012 * (i % 2));
      canvas.drawLine(
        Offset(gx, gy),
        Offset(gx + s * 0.010, gy - s * 0.030),
        Paint()
          ..strokeWidth = s * 0.006
          ..strokeCap = StrokeCap.round
          ..color = primary.withValues(alpha: 0.28),
      );
    }
  }

  @override
  bool shouldRepaint(JourneyFigure old) => old.t != t || old.week != week || old.primary != primary;
}

/// The due-date calculator: a page of a calendar with the date ringed, and the
/// sun that will come up on it.
class CalendarFigure extends CustomPainter {
  const CalendarFigure({
    required this.t,
    required this.primary,
    required this.feel,
    required this.surface,
    this.set = true,
    this.mirrored = false,
  });

  final double t;
  final Color primary;
  final Color feel;
  final Color surface;

  /// Whether the date is already chosen. The page with no due date set drew the
  /// same picture as the page that has one: a ringed day with a heart in it and
  /// a sun up in the sky, on a screen whose whole job was to ask her for a
  /// date. Unset, the day is an empty cell waiting for one, the sun has not
  /// risen, and the pencil is on the page because someone is about to write on
  /// it.
  final bool set;

  /// Right-to-left: the sun and the pencil change sides, because they are
  /// loose objects on a desk and the desk is read from the other end. The page
  /// itself does not mirror: a calendar has an orientation of its own, and a
  /// mirrored calendar is a picture of a calendar in a mirror.
  final bool mirrored;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    _wash(canvas, canvasSize, primary);
    paintInDesignBox(canvas, canvasSize, _draw);
  }

  void _draw(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);

    // The sun, in the open above the page, rising and setting once a cycle.
    // It used to sit behind the page's corner, where it read as a blob stuck to
    // the card rather than as a sun.
    final rise = math.sin(t * 2 * math.pi);
    final sunCentre = Offset(
      size.width * (mirrored ? 0.20 : 0.80),
      size.height * ((set ? 0.17 : 0.29) - 0.035 * rise),
    );
    final sunAlpha = set ? 1.0 : 0.45;
    canvas.drawCircle(sunCentre, s * 0.072,
        Paint()..color = feel.withValues(alpha: 0.13 * sunAlpha));
    // Rays, because a disc inside a soft disc is a coin, and a coin above a
    // calendar says nothing.
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4 + t * 0.5;
      canvas.drawLine(
        sunCentre + Offset(math.cos(a), math.sin(a)) * s * 0.052,
        sunCentre + Offset(math.cos(a), math.sin(a)) * s * 0.072,
        Paint()
          ..strokeWidth = s * 0.008
          ..strokeCap = StrokeCap.round
          ..color = feel.withValues(alpha: 0.55 * sunAlpha),
      );
    }
    canvas.drawCircle(sunCentre, s * 0.036,
        Paint()..color = feel.withValues(alpha: sunAlpha));

    // The page, and the sheet under it: a page lying on a desk rather than a
    // rectangle floating in a wash. One sheet alone in a wide panel was the
    // thing he called under-drawn, and he is right.
    // The page moves to the other side of the panel for right-to-left, so the
    // sun has open sky to sit in rather than the page's corner: mirroring the
    // sun alone put it behind the page.
    final page = Rect.fromLTWH(
      size.width * (mirrored ? 0.33 : 0.11),
      size.height * 0.24,
      size.width * 0.56,
      size.height * 0.58,
    );
    final under = RRect.fromRectAndRadius(
      page.shift(Offset(s * (mirrored ? -0.040 : 0.040), s * 0.036)),
      Radius.circular(s * 0.05),
    );
    canvas.drawRRect(under, Paint()..color = primary.withValues(alpha: 0.10));
    canvas.drawRRect(
      under,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.005
        ..color = primary.withValues(alpha: 0.20),
    );
    final rr = RRect.fromRectAndRadius(page, Radius.circular(s * 0.05));
    canvas.drawRRect(rr, Paint()..color = Colors.white.withValues(alpha: 0.92));
    canvas.drawRRect(
      rr,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.006
        ..color = primary.withValues(alpha: 0.30),
    );
    // The head of the page, and the two rings that hold it.
    canvas.save();
    canvas.clipRRect(rr);
    canvas.drawRect(
      Rect.fromLTWH(page.left, page.top, page.width, page.height * 0.22),
      Paint()
        ..color = primary.withValues(alpha: set ? 0.85 : 0.0)
        ..style = set ? PaintingStyle.fill : PaintingStyle.stroke
        ..strokeWidth = s * 0.006,
    );
    canvas.restore();
    for (var i = 0; i < 2; i++) {
      final x = page.left + page.width * (0.32 + 0.36 * i);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(x, page.top + page.height * 0.06), width: s * 0.028, height: page.height * 0.16),
          Radius.circular(s * 0.02),
        ),
        Paint()..color = primary.withValues(alpha: 0.55),
      );
    }
    // The days: five rows of dots, with one of them marked.
    final ringed = Offset(page.left + page.width * 0.50, page.top + page.height * 0.47);
    // The days. On a page that has a date they are dots she can read the marked
    // one against. On a page that has none they are nearly gone: a full grid of
    // dots says the month is already written, and the only thing that should
    // look written on the unset page is nothing at all.
    final dayAlpha = set ? 0.28 : 0.10;
    for (var row = 0; row < 5; row++) {
      for (var col = 0; col < 5; col++) {
        final p = Offset(
          page.left + page.width * (0.16 + 0.17 * col),
          page.top + page.height * (0.34 + 0.13 * row),
        );
        canvas.drawCircle(p, s * 0.011, Paint()..color = primary.withValues(alpha: dayAlpha));
      }
    }
    // The date she is counting to: a page cell turned over in the accent, with
    // a heart in it. It used to be a ring inside a ring, which is a bullseye,
    // and a bullseye on a calendar says nothing about a baby.
    final pulse = 0.5 + 0.5 * math.sin(t * 2 * math.pi);
    if (set) {
      canvas.drawCircle(ringed, s * (0.070 + 0.012 * pulse),
          Paint()..color = feel.withValues(alpha: 0.14));
      final cell = RRect.fromRectAndRadius(
        Rect.fromCenter(center: ringed, width: s * 0.098, height: s * 0.092),
        Radius.circular(s * 0.026),
      );
      canvas.drawRRect(cell, Paint()..color = feel);
      canvas.drawPath(_heart(ringed, s * 0.062),
          Paint()..color = Colors.white.withValues(alpha: 0.96));
    } else {
      // The day she has not chosen yet: a dashed cell, breathing, with nothing
      // in it. Not a question mark - a question mark is a font, and this has to
      // read the same in Arabic.
      // A dashed cell the same shape as the marked one, not a dashed ring: a
      // ring of dashes turning in place is a loading spinner, and this page is
      // not loading anything.
      final cellPath = Path()
        ..addRRect(RRect.fromRectAndRadius(
          Rect.fromCenter(center: ringed, width: s * 0.098, height: s * 0.092),
          Radius.circular(s * 0.026),
        ));
      final stroke = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.010
        ..strokeCap = StrokeCap.round
        ..color = primary.withValues(alpha: 0.45 + 0.20 * pulse);
      for (final metric in cellPath.computeMetrics()) {
        var d = 0.0;
        while (d < metric.length) {
          canvas.drawPath(metric.extractPath(d, d + s * 0.026), stroke);
          d += s * 0.026 + s * 0.017;
        }
      }
    }

    // The pencil, lying under the page's foot: on the page that still needs a
    // date, because someone is about to write one. On the page that has it, the
    // pencil has done its work and is gone.
    if (set) return;
    canvas.save();
    canvas.translate(size.width * (mirrored ? 0.80 : 0.20), size.height * 0.93);
    canvas.rotate(-0.05);
    final barrel = Rect.fromCenter(center: Offset.zero, width: s * 0.30, height: s * 0.046);
    canvas.drawRRect(
      RRect.fromRectAndRadius(barrel, Radius.circular(s * 0.018)),
      Paint()..color = feel.withValues(alpha: 0.75),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(barrel.left, barrel.top, barrel.left + barrel.width * 0.22, barrel.bottom),
        Radius.circular(s * 0.018),
      ),
      Paint()..color = feel.withValues(alpha: 0.95),
    );
    // The wood and the lead at the point.
    final tip = Path()
      ..moveTo(barrel.right - s * 0.004, barrel.top)
      ..lineTo(barrel.right + s * 0.040, 0)
      ..lineTo(barrel.right - s * 0.004, barrel.bottom)
      ..close();
    canvas.drawPath(tip, Paint()..color = const Color(0xFFF0DCC6));
    canvas.drawCircle(
      Offset(barrel.right + s * 0.024, 0),
      s * 0.007,
      Paint()..color = const Color(0xFF5A4A44),
    );
    canvas.restore();

    // Two small marks in the open corner, so the frame has air and not emptiness.
    canvas.drawCircle(Offset(size.width * 0.16, size.height * 0.14), s * 0.010,
        Paint()..color = primary.withValues(alpha: 0.18));
    canvas.drawCircle(Offset(size.width * 0.26, size.height * 0.10), s * 0.006,
        Paint()..color = primary.withValues(alpha: 0.12));
  }

  @override
  bool shouldRepaint(CalendarFigure old) => old.t != t || old.primary != primary;
}

/// The contraction timer: a foot pressing out from inside, and the belly it
/// presses against. The movement is the press, because that is what she feels.
///
/// The belly is drawn as a body rather than as a stripe: a warm curve that runs
/// off both edges of the frame, with the skin pulling tight where the foot
/// reaches it. The first version had a green line and a pale blob and read as
/// nothing at all.
class KickFigure extends CustomPainter {
  const KickFigure({
    required this.t,
    required this.primary,
    required this.feel,
    required this.surface,
  });

  final double t;
  final Color primary;
  final Color feel;
  final Color surface;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    _wash(canvas, canvasSize, primary);
    paintInDesignBox(canvas, canvasSize, _draw);
  }

  void _draw(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);

    // A belly seen from the front, and a foot breaking out of its edge. The
    // movement is the foot pushing, once a cycle.
    //
    // Two earlier versions drew the belly from the side and the foot inside it,
    // and at this size the foot disappeared into the skin: the drawing read as a
    // peach shape with a blob on its edge. The subject changed rather than the
    // shape. Seen from the front, the foot breaks the silhouette, so it is
    // visible against the panel instead of against skin.
    final press = 0.5 - 0.5 * math.cos(t * 2 * math.pi);
    final w = size.width;
    final h = size.height;
    // Left of centre and smaller than the panel, because the strip on the
    // right is now half the drawing: the belly at its first size ran into it
    // and the foot landed on the paper.
    final bellyC = Offset(w * 0.28, h * 0.55);
    final rx = w * 0.165;
    final ry = h * 0.30;

    // The body the bump sits on. A soft mass filling the foot of the frame was a
    // plinth: it had no change of direction anywhere in it. This one goes in at
    // the waist, out at the hips, and up over a shoulder line, so the eye reads
    // a person leaning rather than a shape filling the bottom of the panel.
    final body = Path()
      ..moveTo(bellyC.dx - rx * 1.46, h * 1.04)
      ..cubicTo(bellyC.dx - rx * 1.42, h * 0.945, bellyC.dx - rx * 1.14, h * 0.94,
          bellyC.dx - rx * 1.06, h * 0.865)
      ..cubicTo(bellyC.dx - rx * 0.99, h * 0.805, bellyC.dx - rx * 0.60, h * 0.78,
          bellyC.dx, h * 0.78)
      ..cubicTo(bellyC.dx + rx * 0.60, h * 0.78, bellyC.dx + rx * 0.99, h * 0.805,
          bellyC.dx + rx * 1.06, h * 0.865)
      ..cubicTo(bellyC.dx + rx * 1.14, h * 0.94, bellyC.dx + rx * 1.42, h * 0.945,
          bellyC.dx + rx * 1.46, h * 1.04)
      ..close();
    canvas.drawPath(
      body,
      Paint()..color = const Color(0xFFF1D6C1).withValues(alpha: 0.90),
    );

    // Not a plain ellipse: fuller at the bottom than at the top, the way a
    // bump sits on a body. An ellipse at this size reads as an egg.
    final belly = Path()
      ..moveTo(bellyC.dx, bellyC.dy - ry)
      ..cubicTo(
        bellyC.dx + rx * 0.72, bellyC.dy - ry * 1.02,
        bellyC.dx + rx * 1.02, bellyC.dy + ry * 0.18,
        bellyC.dx + rx * 0.86, bellyC.dy + ry * 0.62,
      )
      ..cubicTo(
        bellyC.dx + rx * 0.68, bellyC.dy + ry * 1.04,
        bellyC.dx - rx * 0.68, bellyC.dy + ry * 1.04,
        bellyC.dx - rx * 0.86, bellyC.dy + ry * 0.62,
      )
      ..cubicTo(
        bellyC.dx - rx * 1.02, bellyC.dy + ry * 0.18,
        bellyC.dx - rx * 0.72, bellyC.dy - ry * 1.02,
        bellyC.dx, bellyC.dy - ry,
      )
      ..close();
    canvas.drawPath(
      belly,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.45),
          radius: 0.95,
          colors: const [Color(0xFFFBE6D6), Color(0xFFEDC8AF)],
        ).createShader(Rect.fromCenter(center: bellyC, width: rx * 2, height: ry * 2)),
    );
    // The navel, low and small: the one mark that says this is a belly and not
    // an egg.
    canvas.drawOval(
      Rect.fromCenter(
        center: bellyC + Offset(rx * 0.10, ry * 0.42),
        width: s * 0.020,
        height: s * 0.048,
      ),
      Paint()..color = const Color(0xFFD9A88D).withValues(alpha: 0.55),
    );

    // The foot, on the upper right of the edge, pushing out. It sits on the
    // ellipse and moves along its normal, so it is always half outside the
    // belly and always readable.
    const angle = -0.62;
    final normal = Offset(math.cos(angle), math.sin(angle));
    final edge = bellyC + Offset(rx * math.cos(angle), ry * math.sin(angle));
    final footC = edge + normal * s * (0.010 + 0.030 * press);
    canvas.save();
    canvas.translate(footC.dx, footC.dy);
    canvas.rotate(angle + math.pi / 2);
    final sole = Rect.fromCenter(center: Offset.zero, width: s * 0.170, height: s * 0.115);
    final skin = Paint()..color = const Color(0xFFFBE9DA);
    canvas.drawOval(sole, skin);
    // The toes, standing proud of the sole so they are visible at this size.
    final toeEdge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.005
      ..color = const Color(0xFFD9A88D).withValues(alpha: 0.70);
    for (var i = 0; i < 4; i++) {
      final tc = Offset(s * (0.086 - i * 0.001), -s * 0.036 + i * s * 0.024);
      final tr = s * (0.0170 - i * 0.0012);
      canvas.drawCircle(tc, tr, skin);
      canvas.drawCircle(tc, tr, toeEdge);
    }
    canvas.drawOval(
      sole,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.006
        ..color = const Color(0xFFD9A88D).withValues(alpha: 0.65),
    );
    canvas.restore();

    // The strip on the right: the other half of what a contraction is. The
    // belly is the feeling; the timing is the thing she is asked to write
    // down. Drawn as a paper trace with peaks on it, with a marker walking
    // across it once a cycle, so the panel holds two things instead of a
    // figure in an empty wash.
    final stripRect = Rect.fromLTRB(w * 0.615, h * 0.235, w * 0.955, h * 0.795);
    final strip = RRect.fromRectAndRadius(stripRect, Radius.circular(s * 0.030));
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(stripRect.center.dx, stripRect.bottom + s * 0.020),
        width: stripRect.width * 1.05,
        height: s * 0.045,
      ),
      Paint()
        ..color = primary.withValues(alpha: 0.12)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.016),
    );
    canvas.drawRRect(strip, Paint()..color = Colors.white.withValues(alpha: 0.94));
    canvas.drawRRect(
      strip,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.005
        ..color = primary.withValues(alpha: 0.30),
    );
    // A tab along the top edge, the way a monitor strip is headed.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(stripRect.left, stripRect.top, stripRect.right,
            stripRect.top + s * 0.055),
        Radius.circular(s * 0.030),
      ),
      Paint()..color = primary.withValues(alpha: 0.55),
    );
    // The trace: a baseline with four peaks on it, spaced unevenly the way real
    // ones are, so it reads as a record rather than as a saw blade.
    final baseY = stripRect.bottom - s * 0.075;
    final trace = Path()..moveTo(stripRect.left + s * 0.030, baseY);
    const peaks = [0.16, 0.40, 0.66, 0.88];
    const heights = [0.62, 0.86, 0.70, 0.50];
    for (var i = 0; i < peaks.length; i++) {
      final px = stripRect.left + stripRect.width * peaks[i];
      final py = baseY - stripRect.height * 0.46 * heights[i];
      final half = stripRect.width * 0.075;
      trace.cubicTo(px - half, baseY, px - half * 0.45, py, px, py);
      trace.cubicTo(px + half * 0.45, py, px + half, baseY, px + half, baseY);
    }
    trace.lineTo(stripRect.right - s * 0.030, baseY);
    canvas.drawPath(
      trace,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.010
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = primary.withValues(alpha: 0.85),
    );
    // The marker, walking the strip: where she is on it right now.
    final walk = t % 1.0;
    final mx = stripRect.left + s * 0.030 + (stripRect.width - s * 0.060) * walk;
    canvas.drawLine(
      Offset(mx, stripRect.top + s * 0.075),
      Offset(mx, stripRect.bottom - s * 0.030),
      Paint()
        ..strokeWidth = s * 0.007
        ..strokeCap = StrokeCap.round
        ..color = feel.withValues(alpha: 0.55),
    );

    // Two short arcs outside the foot, in the section colour: the push, not a
    // ripple and not a target.
    for (var i = 0; i < 2; i++) {
      final phase = (t + i * 0.5) % 1.0;
      canvas.drawArc(
        Rect.fromCenter(
          center: edge + normal * s * 0.030,
          width: s * (0.18 + 0.16 * phase),
          height: s * (0.18 + 0.16 * phase),
        ),
        angle - 0.55,
        1.10,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.009
          ..strokeCap = StrokeCap.round
          ..color = feel.withValues(alpha: 0.30 * (1 - phase)),
      );
    }
  }

  @override
  bool shouldRepaint(KickFigure old) => old.t != t || old.primary != primary;
}

/// The weight-gain calculator: a measured curve, the band that is normal, and
/// the point she is at. It is a chart, drawn like a chart, because a
/// measurement should look measured rather than illustrated.
class WeightFigure extends CustomPainter {
  const WeightFigure({
    required this.t,
    required this.primary,
    required this.feel,
    required this.surface,
  });

  final double t;
  final Color primary;
  final Color feel;
  final Color surface;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    _wash(canvas, canvasSize, primary);
    paintInDesignBox(canvas, canvasSize, _draw);
  }

  void _draw(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final w = size.width;
    final h = size.height;

    // A chart on a board, not a chart in a wash. The first version floated a
    // grid and a curve in the panel and it read as a diagram dropped on a
    // background; the night room, which is the density everything is held to,
    // has a room in it. This has a board, a clip holding the sheet, an axis
    // with ticks to read the curve against, and a pencil at the foot, because
    // this is the page she writes a number on.
    final board = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.055, h * 0.105, w * 0.945, h * 0.845),
      Radius.circular(s * 0.030),
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(board.center.dx, board.bottom + s * 0.018),
        width: board.width * 0.94,
        height: s * 0.050,
      ),
      Paint()
        ..color = primary.withValues(alpha: 0.14)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.018),
    );
    canvas.drawRRect(
      board,
      Paint()..color = Color.alphaBlend(primary.withValues(alpha: 0.55), const Color(0xFFF7E9DE)),
    );
    final sheet = RRect.fromRectAndRadius(
      Rect.fromLTRB(board.left + s * 0.018, board.top + s * 0.030,
          board.right - s * 0.018, board.bottom - s * 0.018),
      Radius.circular(s * 0.016),
    );
    canvas.drawRRect(sheet, Paint()..color = Colors.white.withValues(alpha: 0.95));
    // The clip at the top, straddling the board's edge.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(board.center.dx, board.top + s * 0.012),
          width: s * 0.150,
          height: s * 0.062,
        ),
        Radius.circular(s * 0.020),
      ),
      Paint()..color = feel.withValues(alpha: 0.85),
    );
    canvas.drawCircle(
      Offset(board.center.dx, board.top + s * 0.014),
      s * 0.010,
      Paint()..color = Colors.white.withValues(alpha: 0.75),
    );

    // The plot, inside the sheet, with room at the left and foot for the axis.
    final plot = Rect.fromLTRB(sheet.left + s * 0.085, sheet.top + s * 0.055,
        sheet.right - s * 0.035, sheet.bottom - s * 0.085);

    // The band she is looking for, wide enough that the curve cannot leave it.
    // A curve that climbs out of the top of the band on a weight calculator is
    // a picture telling a pregnant woman she has gone over, and this drawing
    // never gives a verdict.
    final bandTop = plot.top + plot.height * 0.20;
    final bandBottom = plot.top + plot.height * 0.82;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(plot.left, bandTop, plot.right, bandBottom),
        Radius.circular(s * 0.030),
      ),
      Paint()..color = primary.withValues(alpha: 0.16),
    );

    // The axis, with ticks: a chart has an axis, and the ticks are what make it
    // read as measured rather than as decorative.
    final axis = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.006
      ..strokeCap = StrokeCap.round
      ..color = primary.withValues(alpha: 0.45);
    canvas.drawLine(Offset(plot.left, plot.top), Offset(plot.left, plot.bottom), axis);
    canvas.drawLine(Offset(plot.left, plot.bottom), Offset(plot.right, plot.bottom), axis);
    for (var i = 0; i <= 4; i++) {
      final y = plot.top + plot.height * i / 4;
      canvas.drawLine(
        Offset(plot.left - s * 0.018, y),
        Offset(plot.left, y),
        axis,
      );
    }
    for (var i = 0; i <= 4; i++) {
      final x = plot.left + plot.width * i / 4;
      canvas.drawLine(
        Offset(x, plot.bottom),
        Offset(x, plot.bottom + s * 0.016),
        axis,
      );
    }
    // Two faint rules inside the plot, so the band has something to sit on.
    final grid = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.004
      ..color = primary.withValues(alpha: 0.14);
    for (var i = 1; i < 4; i++) {
      final y = plot.top + plot.height * i / 4;
      canvas.drawLine(Offset(plot.left, y), Offset(plot.right, y), grid);
    }

    // The curve: kilograms gained, rising and then flattening, the way gain
    // goes, and staying inside the band the whole way.
    double curveY(double f) =>
        bandBottom - (bandBottom - bandTop) * (0.12 + 0.70 * (1 - math.pow(1 - f, 1.7)).toDouble());
    final curve = Path()..moveTo(plot.left, curveY(0));
    for (var i = 1; i <= 24; i++) {
      final f = i / 24;
      curve.lineTo(plot.left + plot.width * f, curveY(f));
    }
    canvas.drawPath(
      curve,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.016
        ..strokeCap = StrokeCap.round
        ..color = primary,
    );

    // The point she is at, travelling along the curve once a cycle: a filled
    // point with a white collar, never a ring, because a ring on a chart reads
    // as a target and a target on a weight chart is a verdict.
    final f = 0.35 + 0.30 * (0.5 - 0.5 * math.cos(t * 2 * math.pi));
    final dot = Offset(plot.left + plot.width * f, curveY(f));
    canvas.drawCircle(dot, s * 0.042, Paint()..color = Colors.white.withValues(alpha: 0.95));
    canvas.drawCircle(dot, s * 0.027, Paint()..color = feel);

    // No pencil. It was decoration that cost a reader a half-second of "what
    // is that", and the clip on the board already says this is a sheet of paper.
  }

  @override
  bool shouldRepaint(WeightFigure old) => old.t != t || old.primary != primary;
}

/// The appointments page: a clock with a heart where the twelve would be, and a
/// sweep hand that goes round once a cycle. The movement is the hand, which is
/// the one thing on the screen that is actually about time.
/// A heart centred on [c], [size] wide. Used wherever a heart is the mark.
void _heartAt(Canvas canvas, Offset c, double size, Color color) {
  final w = size / 2;
  final path = Path()
    ..moveTo(c.dx, c.dy + w * 0.85)
    ..cubicTo(c.dx - w * 1.45, c.dy + w * 0.05, c.dx - w * 0.75, c.dy - w * 1.05, c.dx, c.dy - w * 0.30)
    ..cubicTo(c.dx + w * 0.75, c.dy - w * 1.05, c.dx + w * 1.45, c.dy + w * 0.05, c.dx, c.dy + w * 0.85)
    ..close();
  canvas.drawPath(path, Paint()..color = color);
}

class AppointmentFigure extends CustomPainter {
  const AppointmentFigure({
    required this.t,
    required this.primary,
    required this.feel,
    required this.surface,
  });

  final double t;
  final Color primary;
  final Color feel;
  final Color surface;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    _wash(canvas, canvasSize, primary);
    paintInDesignBox(canvas, canvasSize, _draw);
  }

  void _draw(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    // Off to the right, because the frame now holds two things: the clock and
    // the appointment slip it is counting down to.
    final centre = Offset(size.width * 0.60, size.height * 0.46);
    final r = s * 0.36;

    canvas.drawCircle(centre, r, Paint()..color = Colors.white.withValues(alpha: 0.90));
    canvas.drawCircle(
      centre,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.010
        ..color = primary.withValues(alpha: 0.55),
    );
    // The hours: twelve ticks, longer at the quarters.
    for (var i = 1; i < 12; i++) {
      final a = i * math.pi / 6 - math.pi / 2;
      final long = i % 3 == 0;
      final from = centre + Offset(math.cos(a), math.sin(a)) * r * (long ? 0.72 : 0.80);
      final to = centre + Offset(math.cos(a), math.sin(a)) * r * 0.88;
      canvas.drawLine(
        from,
        to,
        Paint()
          ..strokeWidth = s * (long ? 0.012 : 0.007)
          ..strokeCap = StrokeCap.round
          ..color = primary.withValues(alpha: long ? 0.65 : 0.35),
      );
    }
    // No hand. It used to sweep, and at the moment the frame was taken it
    // pointed at six, which means nothing on a page about dates: an arbitrary
    // hand is worse than no hand, because it invites her to read a time. Nor is
    // there a pin left where the hand turned, because a dot in the middle with
    // a mark above it is a hand pointing at twelve however it is drawn. The
    // face keeps its ticks and a heart where the pivot was, and the movement on
    // this drawing is the heart on the slip beating.
    _heartAt(canvas, centre, s * 0.105, feel.withValues(alpha: 0.90));

    // A soft shadow under each object, so they stand on something instead of
    // floating in the wash, and the panel reads as a desk with two things on it.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(centre.dx, centre.dy + r * 1.02),
        width: r * 1.7,
        height: s * 0.055,
      ),
      Paint()
        ..color = primary.withValues(alpha: 0.13)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, s * 0.020),
    );

    // The slip: a card with three lines and a heart punched in it, tucked under
    // the clock. The clock alone in a 320 wide panel was one figure in a wash;
    // a clock and the thing it is counting to is a scene.
    final slip = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.05, size.height * 0.26, s * 0.40, s * 0.66),
      Radius.circular(s * 0.035),
    );
    canvas.drawRRect(slip, Paint()..color = Colors.white.withValues(alpha: 0.94));
    canvas.drawRRect(
      slip,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.006
        ..color = primary.withValues(alpha: 0.35),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(slip.left, slip.top, slip.right, slip.top + s * 0.10),
        Radius.circular(s * 0.035),
      ),
      Paint()..color = primary.withValues(alpha: 0.80),
    );
    for (var i = 0; i < 3; i++) {
      final y = slip.top + s * 0.20 + i * s * 0.10;
      canvas.drawLine(
        Offset(slip.left + s * 0.040, y),
        Offset(slip.right - s * (i == 2 ? 0.16 : 0.040), y),
        Paint()
          ..strokeWidth = s * 0.016
          ..strokeCap = StrokeCap.round
          ..color = primary.withValues(alpha: 0.24),
      );
    }
    // A clip over the top edge, so the slip is pinned to something.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(slip.left + s * 0.040, slip.top - s * 0.020, s * 0.055, s * 0.070),
        Radius.circular(s * 0.020),
      ),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.011
        ..color = feel.withValues(alpha: 0.70),
    );
    // The heart on the slip beats, twice a cycle, gently. It is the one thing
    // on this drawing that moves now, and it means something: the appointment
    // is a date her body is counting to.
    final beat = heartbeat(t);
    final heartCentre = Offset(slip.left + s * 0.075, slip.bottom - s * 0.075);
    canvas.drawCircle(
      heartCentre,
      s * (0.085 + 0.014 * beat),
      Paint()..color = feel.withValues(alpha: 0.10 + 0.10 * beat),
    );
    canvas.drawPath(
      _heart(heartCentre, s * (0.070 + 0.008 * beat)),
      Paint()..color = feel.withValues(alpha: 0.90),
    );
  }

  @override
  bool shouldRepaint(AppointmentFigure old) => old.t != t || old.primary != primary;
}

/// The postpartum pages: a cot with a swaddled baby in it.
///
/// The first version was a mother holding a bundle, and it read as an arch with
/// a peach blob under it. A human figure in this flat style needs a head, a
/// shoulder line and an arm that reads as a limb, which is three problems on
/// the smallest drawing in the app. A cot has none of them, it says the thing
/// the postpartum pages are about (the baby is here now), and it is still
/// legible at forty pixels.
class CotFigure extends CustomPainter {
  const CotFigure({
    required this.t,
    required this.primary,
    required this.feel,
    required this.surface,
  });

  final double t;
  final Color primary;
  final Color feel;
  final Color surface;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    _wash(canvas, canvasSize, primary);
    paintInDesignBox(canvas, canvasSize, _draw);
  }

  void _draw(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final breath = math.sin(t * 2 * math.pi) * s * 0.004;

    // The wall and the floor, so the cot stands in a room. A cot floating in a
    // wash is the same fault as a chart floating in a wash: one object, no
    // place.
    final floorY = size.height * 0.885;
    canvas.drawLine(
      Offset(0, floorY),
      Offset(size.width, floorY),
      Paint()
        ..strokeWidth = s * 0.006
        ..color = primary.withValues(alpha: 0.16),
    );
    // A rug under the cot, with two stripes, because a bare floor is a diagram
    // of a floor.
    final rug = Rect.fromCenter(
      center: Offset(size.width * 0.50, floorY + size.height * 0.055),
      width: size.width * 0.62,
      height: size.height * 0.105,
    );
    canvas.drawOval(rug, Paint()..color = feel.withValues(alpha: 0.30));
    for (var i = 0; i < 2; i++) {
      canvas.drawOval(
        Rect.fromCenter(
          center: rug.center,
          width: rug.width * (0.72 - i * 0.26),
          height: rug.height * (0.62 - i * 0.22),
        ),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.006
          ..color = feel.withValues(alpha: 0.45),
      );
    }

    // A mobile over the cot: an arm, three threads and three small shapes, the
    // whole thing swaying slowly. It is the motion on this panel now, and it is
    // the one thing on a nursery wall that is meant to move.
    final sway = math.sin(t * 2 * math.pi) * 0.10;
    canvas.save();
    canvas.translate(size.width * 0.42, size.height * 0.02);
    canvas.rotate(sway);
    canvas.drawPath(
      Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(size.width * 0.10, -size.height * 0.03,
            size.width * 0.26, size.height * 0.045),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.010
        ..strokeCap = StrokeCap.round
        ..color = primary.withValues(alpha: 0.55),
    );
    final hangY = size.height * 0.045;
    for (var i = 0; i < 3; i++) {
      final x = size.width * (0.05 + i * 0.075);
      final drop = size.height * (0.075 + 0.010 * math.sin(t * 2 * math.pi + i));
      canvas.drawLine(
        Offset(x, hangY),
        Offset(x, hangY + drop),
        Paint()
          ..strokeWidth = s * 0.005
          ..color = primary.withValues(alpha: 0.35),
      );
      final c = Offset(x, hangY + drop + s * 0.030);
      if (i == 0) {
        // A star.
        final star = Path();
        for (var k = 0; k < 10; k++) {
          final a = -math.pi / 2 + k * math.pi / 5;
          final r = k.isEven ? s * 0.030 : s * 0.013;
          final pt = c + Offset(math.cos(a), math.sin(a)) * r;
          k == 0 ? star.moveTo(pt.dx, pt.dy) : star.lineTo(pt.dx, pt.dy);
        }
        star.close();
        canvas.drawPath(star, Paint()..color = feel.withValues(alpha: 0.85));
      } else if (i == 1) {
        // A moon.
        canvas.drawPath(
          Path.combine(
            PathOperation.difference,
            Path()..addOval(Rect.fromCircle(center: c, radius: s * 0.030)),
            Path()
              ..addOval(Rect.fromCircle(
                  center: c + Offset(s * 0.014, -s * 0.010), radius: s * 0.026)),
          ),
          Paint()..color = primary.withValues(alpha: 0.70),
        );
      } else {
        canvas.drawCircle(c, s * 0.022, Paint()..color = feel.withValues(alpha: 0.55));
      }
    }
    canvas.restore();

    final wood = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..color = primary.withValues(alpha: 0.75);

    // The cot, seen from the side: two end panels standing proud of the rails,
    // a top and a bottom rail, and slats between them. The first version was
    // seven equal bars with no ends, which read as a fence with a mattress
    // behind it rather than as a cot.
    final left = size.width * 0.14;
    final right = size.width * 0.86;
    final top = size.height * 0.42;
    final bottom = size.height * 0.78;
    final postTop = top - size.height * 0.13;
    canvas.drawLine(Offset(left, postTop), Offset(left, bottom), wood..strokeWidth = s * 0.032);
    canvas.drawLine(Offset(right, postTop), Offset(right, bottom), wood..strokeWidth = s * 0.032);
    canvas.drawLine(Offset(left, top), Offset(right, top), wood..strokeWidth = s * 0.020);
    canvas.drawLine(Offset(left, bottom), Offset(right, bottom), wood..strokeWidth = s * 0.026);
    for (var i = 1; i < 6; i++) {
      final x = left + (right - left) * i / 6;
      canvas.drawLine(
        Offset(x, top + size.height * 0.01),
        Offset(x, bottom),
        wood..strokeWidth = s * 0.014,
      );
    }
    // The legs, so it stands on the floor rather than floating.
    canvas.drawLine(Offset(left, bottom), Offset(left, bottom + size.height * 0.09), wood..strokeWidth = s * 0.032);
    canvas.drawLine(Offset(right, bottom), Offset(right, bottom + size.height * 0.09), wood..strokeWidth = s * 0.032);

    // The mattress, the pillow at the head end, and the blanket over the lower
    // half. The pillow is its own shape: the first version drew the mattress
    // white all the way along and it read as one long slab with a bump on it.
    final mattress = Rect.fromLTRB(
      left + s * 0.03,
      bottom - size.height * 0.13,
      right - s * 0.03,
      bottom - s * 0.01,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(mattress, Radius.circular(s * 0.03)),
      Paint()..color = Colors.white.withValues(alpha: 0.95),
    );
    final pillow = Rect.fromLTWH(
      mattress.left + s * 0.015,
      mattress.top - size.height * 0.030,
      mattress.width * 0.26,
      size.height * 0.085,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(pillow, Radius.circular(s * 0.035)),
      Paint()..color = Colors.white,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(pillow, Radius.circular(s * 0.035)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.004
        ..color = primary.withValues(alpha: 0.20),
    );

    // The baby: a head on the pillow, one shut eye, a cheek, and the shoulder
    // going under the blanket. The first version was a circle
    // with a dot on a beige tube, and it read as a lollipop.
    final headR = s * 0.082;
    final head = Offset(
      pillow.right - s * 0.020,
      pillow.center.dy - size.height * 0.020 + breath,
    );
    canvas.drawCircle(head, headR, Paint()..color = const Color(0xFFF4D8C3));
    // No hair. A tuft at this size is three pixels above the skull, and three
    // pixels above a skull is a smudge rather than hair: at forty pixels it read
    // as a hook floating over the head.
    canvas.drawPath(
      Path()
        ..moveTo(head.dx - headR * 0.56, head.dy + headR * 0.02)
        ..quadraticBezierTo(
          head.dx - headR * 0.30, head.dy + headR * 0.30,
          head.dx - headR * 0.04, head.dy + headR * 0.02,
        ),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.008
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFF7C4B43).withValues(alpha: 0.80),
    );
    canvas.drawCircle(
      head + Offset(-headR * 0.34, headR * 0.44),
      s * 0.013,
      Paint()..color = const Color(0xFFE3A096).withValues(alpha: 0.35),
    );

    // The blanket, from the shoulder to the foot of the cot, with the sheet
    // turned down over it.
    final blanket = RRect.fromRectAndRadius(
      Rect.fromLTRB(
        head.dx + headR * 0.85,
        mattress.top - size.height * 0.045 + breath,
        mattress.right - s * 0.010,
        mattress.bottom,
      ),
      Radius.circular(s * 0.035),
    );
    canvas.drawRRect(
      blanket,
      Paint()..color = Color.alphaBlend(feel.withValues(alpha: 0.30), const Color(0xFFF7E7D6)),
    );
    // The sheet turned down over the blanket: a cream band across the head end,
    // with a shadow line under it and a soft shadow at its edge. The first
    // version drew the fold in white at 85% on a pale blanket, which at the size
    // this is actually seen at was no fold at all, and the blanket read as a
    // length of timber.
    final fold = Rect.fromLTRB(
      blanket.left + s * 0.006,
      blanket.top + s * 0.002,
      blanket.right - s * 0.014,
      blanket.top + s * 0.042,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        fold,
        topLeft: Radius.circular(s * 0.060),
        topRight: Radius.circular(s * 0.030),
      ),
      Paint()..color = const Color(0xFFFFFCF6),
    );
    canvas.drawLine(
      Offset(fold.left + s * 0.020, fold.bottom),
      Offset(fold.right, fold.bottom),
      Paint()
        ..strokeWidth = s * 0.006
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFFD9A88D).withValues(alpha: 0.50),
    );
  }

  @override
  bool shouldRepaint(CotFigure old) => old.t != t || old.primary != primary;
}

/// The 3am answer: a room at night. A moon, three stars that come and go, and a
/// lamp with a warm pool under it. It is the one drawing in the set that is
/// dark, because that is the thing it is about.
class NightFigure extends CustomPainter {
  const NightFigure({
    required this.t,
    required this.primary,
    required this.feel,
    required this.surface,
  });

  final double t;
  final Color primary;
  final Color feel;
  final Color surface;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final s = math.min(canvasSize.width, canvasSize.height);
    final rect = Offset.zero & canvasSize;
    // The room: not the section wash. Night is its own colour, and it is the
    // darkest thing in the app on purpose.
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(s * 0.10)),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.alphaBlend(primary.withValues(alpha: 0.55), const Color(0xFF111C33)),
            const Color(0xFF0B1424),
          ],
        ).createShader(rect),
    );

    paintInDesignBox(
      canvas,
      canvasSize,
      (canvas, size) => _nightRoom(canvas, size, math.min(size.width, size.height)),
    );
  }

  void _nightRoom(Canvas canvas, Size size, double s) {
    // The moon: a crescent cut out of one disc by another. It used to be a
    // cream disc with a navy disc laid over it, and because the room is a
    // gradient the cover never matched the sky it was supposed to be hiding.
    final moon = Offset(size.width * 0.74, size.height * 0.24);
    final crescent = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: moon, radius: s * 0.105)),
      Path()
        ..addOval(
          Rect.fromCircle(center: moon + Offset(s * 0.048, -s * 0.028), radius: s * 0.096),
        ),
    );
    canvas.drawPath(crescent, Paint()..color = const Color(0xFFF6EFD9));

    // Three stars, each on its own slow fade.
    for (var i = 0; i < 3; i++) {
      // Never all the way out: a star that goes to nothing over navy reads as a
      // dead pixel rather than as a star.
      final twinkle = 0.62 + 0.38 * (0.5 + 0.5 * math.sin((t + i / 3) * 2 * math.pi));
      final p = Offset(size.width * (0.20 + 0.18 * i), size.height * (0.18 + 0.10 * (i % 2)));
      canvas.drawCircle(p, s * 0.012, Paint()..color = const Color(0xFFF6EFD9).withValues(alpha: twinkle));
    }

    // The lamp: a shade, a stand, and the pool of light it makes. The table it
    // stands on is drawn before the lamp, so the lamp has something to stand
    // on; the first version had the stand ending in mid-air above a line that
    // ran the whole width of the panel, which read as a wire.
    final lamp = Offset(size.width * 0.28, size.height * 0.50);
    final tableY = size.height * 0.84;
    // The shadow first, the table over it: the other way round, the shadow's
    // edge cut a gap in the table line and the lamp stood on a broken line.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(lamp.dx, tableY),
        width: s * 0.34,
        height: s * 0.050,
      ),
      Paint()..color = const Color(0xFF0A1120).withValues(alpha: 0.45),
    );
    canvas.drawLine(
      Offset(size.width * 0.10, tableY),
      Offset(size.width * 0.48, tableY),
      Paint()
        ..strokeWidth = s * 0.012
        ..strokeCap = StrokeCap.round
        ..color = Colors.white.withValues(alpha: 0.26),
    );
    canvas.drawCircle(
      lamp + Offset(0, s * 0.20),
      s * 0.30,
      Paint()
        ..shader = RadialGradient(
          colors: [feel.withValues(alpha: 0.30), feel.withValues(alpha: 0.0)],
        ).createShader(Rect.fromCircle(center: lamp + Offset(0, s * 0.20), radius: s * 0.30)),
    );
    canvas.drawPath(
      Path()
        ..moveTo(lamp.dx - s * 0.115, lamp.dy)
        ..lineTo(lamp.dx + s * 0.115, lamp.dy)
        ..lineTo(lamp.dx + s * 0.080, lamp.dy - s * 0.115)
        ..lineTo(lamp.dx - s * 0.080, lamp.dy - s * 0.115)
        ..close(),
      Paint()..color = const Color(0xFFF3D9A8),
    );
    canvas.drawLine(
      lamp + Offset(0, s * 0.005),
      Offset(lamp.dx, tableY),
      Paint()
        ..strokeWidth = s * 0.012
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFFF3D9A8).withValues(alpha: 0.8),
    );
  }

  @override
  bool shouldRepaint(NightFigure old) => old.t != t || old.primary != primary;
}
