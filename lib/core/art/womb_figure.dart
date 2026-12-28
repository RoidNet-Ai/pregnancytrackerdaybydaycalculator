import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'fetal_proportions.dart';
import 'motion.dart';

/// The baby, in the sac, at the week she is reading about.
///
/// This is the most-seen drawing in the app: it sits at the head of every week
/// page, forty-two times, in both languages. So it is drawn from measurements
/// rather than from how it looks. [fetalProportions] carries the week's head
/// width and femur length, and every part of the figure is laid out in
/// millimetres from those two numbers: the head is as wide as a head is, the
/// crown-to-rump length is three head widths, the limbs are as long as femurs
/// are, and the eyes are shut until 26 weeks because the lids are fused until
/// then. A week 8 comma and a week 36 baby are the same figure at the two ends
/// of one table.
///
/// The cord leaves the umbilicus, in the middle of the abdomen, and passes in
/// front of the arm. That is not a detail: a woman who has had a baby knows
/// where the cord attaches, and a cord leaving from behind the head is the kind
/// of mistake that makes her stop trusting the rest of the page.
///
/// It moves the way a baby in water moves: a couple of degrees of rock, the
/// cord swaying a half beat behind the body, and the chest glowing on a
/// heartbeat faster than hers. One thing moves at a time.
class WombFigure extends CustomPainter {
  const WombFigure({
    required this.t,
    required this.week,
    required this.primary,
    required this.feel,
    required this.surface,
    this.ground = true,
  });

  /// Position in the cycle, 0 to 1.
  final double t;

  /// Gestational week: drives size, proportions and whether the eyes are open.
  final int week;

  /// The section's colour. The water and the wall of the sac take it, so the
  /// drawing belongs to the section it sits in.
  final Color primary;

  /// The second colour, for the cord's deeper line and the placenta's vessels.
  final Color feel;

  final Color surface;

  /// Whether the drawing paints its own tinted ground. A drawing on a page is
  /// a drawing; a drawing in a rounded tinted square is a picture in a card,
  /// and the card is what makes it look like an asset someone placed. The hero
  /// on the home page passes false and sits on the page; the week head keeps
  /// its ground, where it is the only thing on an otherwise white screen.
  final bool ground;

  /// Warm skin, deliberately not the section colour: a teal baby would be a
  /// diagram of a baby. The section colour lives in the water around it.
  static const Color _skin = Color(0xFFF4D8C3);
  static const Color _skinShade = Color(0xFFDFB49B);
  static const Color _blush = Color(0xFFE3A096);
  static const Color _ink = Color(0xFF7C4B43);

  /// The sac, in head widths, by week. It is not a constant, because the sac
  /// does not grow at the same rate as the baby: at 8 weeks the embryo fills
  /// about half the water it floats in, and at 22 weeks it fills most of it.
  /// That difference is the reason a week 8 drawing is not a week 36 drawing
  /// scaled down, and it is visible in one glance.
  static double _sacInHeads(int week) {
    final w = week.clamp(4, 40);
    if (w <= 22) return 6.0 - (w - 4) * (3.0 / 18);
    return 3.0 - (w - 22) * (0.1 / 18);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final w = size.width;
    final h = size.height;
    final rect = Offset.zero & size;
    final p = proportionFor(week);

    // The ground: the section's colour as a wash, strongest at the top left and
    // gone by the foot, so the drawing sits in the page rather than in a
    // coloured box.
    if (ground) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(s * 0.10)),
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

    final centre = Offset(w * 0.5, h * 0.52);
    final sacMm = _sacInHeads(week) * p.headMm;
    final pxPerMm = (s * 0.78) / sacMm;
    final d = p.headMm * pxPerMm; // one head width, in pixels

    // The sac: fluid, a wall, and nothing else. A ring would read as a badge.
    final sac = Rect.fromCenter(center: centre, width: s * 0.78, height: s * 0.78);
    canvas.drawOval(
      sac,
      Paint()..color = Color.alphaBlend(primary.withValues(alpha: 0.09), Colors.white),
    );
    canvas.drawOval(
      sac.deflate(s * 0.004),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.006
        ..color = primary.withValues(alpha: 0.22),
    );

    // The placenta, on the wall above and to the side, drawn before the baby so
    // the cord can cross in front of everything. Its colour is close in value
    // to the skin on purpose: it is the afterbirth, not the subject, and a
    // saturated placenta takes the eye off the baby every time.
    _placenta(canvas, centre, d, s);

    canvas.save();
    canvas.translate(centre.dx, centre.dy + d * 0.10);
    // The curl: a fetus at this age is flexed, chin toward the chest, knees up,
    // and the compact outline is what people recognise. So the figure leans
    // forward a little and is drawn a little shorter than it is long.
    canvas.rotate(0.16 + math.sin(t * 2 * math.pi) * 0.035);
    canvas.scale(1.04, 0.94);

    _baby(canvas, d, p);
    canvas.restore();
  }

  /// The placenta: a body with a few vessels, sitting on the wall.
  ///
  /// It is drawn in a muted rose rather than a saturated one, and its vessels
  /// stay inside its own outline. The first pass had them running out across
  /// the frame like scratches, and had the whole organ as the most saturated
  /// thing on screen, which pulled the eye off the baby.
  void _placenta(Canvas canvas, Offset centre, double d, double s) {
    final anchor = centre + Offset(d * 1.18, -d * 1.02);
    final path = Path()
      ..moveTo(anchor.dx - d * 0.46, anchor.dy + d * 0.04)
      ..cubicTo(
        anchor.dx - d * 0.40, anchor.dy - d * 0.40,
        anchor.dx + d * 0.22, anchor.dy - d * 0.44,
        anchor.dx + d * 0.46, anchor.dy - d * 0.04,
      )
      ..cubicTo(
        anchor.dx + d * 0.52, anchor.dy + d * 0.36,
        anchor.dx - d * 0.14, anchor.dy + d * 0.40,
        anchor.dx - d * 0.46, anchor.dy + d * 0.04,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = const Color(0xFFDCAEA6));
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.0035
        ..color = const Color(0xFFC68F87).withValues(alpha: 0.75),
    );
    final vessel = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.004
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFBB7F77).withValues(alpha: 0.65);
    for (var i = 0; i < 3; i++) {
      final dy = anchor.dy - d * 0.18 + i * d * 0.18;
      canvas.drawPath(
        Path()
          ..moveTo(anchor.dx - d * 0.28, dy)
          ..quadraticBezierTo(anchor.dx - d * 0.04, dy + d * 0.04, anchor.dx + d * 0.22, dy - d * 0.02),
        vessel,
      );
    }
  }

  void _baby(Canvas canvas, double d, FetalProportion p) {
    // Before about twelve weeks there is no torso to draw. An embryo is a
    // curled comma with a head on it: the head is close to half the whole
    // length, the body tapers into a tail, and the limbs are paddles on the
    // flanks rather than arms and legs. Drawing the term figure at this size
    // was a small doll, and a small doll at eight weeks is a claim the
    // measurements do not support.
    if (week <= 11) {
      _embryo(canvas, d, p);
      return;
    }
    final skin = Paint()..color = _skin;
    final limbWidth = d * (0.12 + 0.04 * (week / 40));

    // The torso: a back on the right that is one long convex curve, a belly on
    // the left that is fuller, a waist between them and a rump at the foot.
    // Crown to rump is three head widths, measured from the top of the head.
    final torso = Path()
      ..moveTo(-d * 0.18, -d * 0.22)
      ..cubicTo(d * 0.30, -d * 0.20, d * 0.46, d * 0.40, d * 0.36, d * 0.95)
      ..cubicTo(d * 0.30, d * 1.34, d * 0.16, d * 1.58, -d * 0.06, d * 1.60)
      ..cubicTo(-d * 0.30, d * 1.62, -d * 0.46, d * 1.40, -d * 0.46, d * 1.02)
      ..cubicTo(-d * 0.46, d * 0.62, -d * 0.52, d * 0.20, -d * 0.18, -d * 0.22)
      ..close();
    canvas.drawPath(
      torso,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_skin, _skinShade],
        ).createShader(torso.getBounds()),
    );
    // An edge, because the figure is the palest thing on a pale halo.
    //
    // Measured: the skin fill and the halo are 1.23 to 1 in luminance - the same
    // lightness, eleven points apart in green - so on a dimmed screen the body
    // dissolves into the circle behind it and the drawing stops being a drawing.
    // One warm line at 0.45 gives the shape an edge without turning it into a
    // cartoon outline: the same ink the face uses, thin enough to read as a
    // drawn edge rather than a border.
    canvas.drawPath(
      torso,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = d * 0.016
        ..strokeJoin = StrokeJoin.round
        ..color = _ink.withValues(alpha: 0.62),
    );
    // The spine, drawn as a soft line down the back rather than as an outline,
    // so the torso has a side that is the back and a side that is the front.
    canvas.drawPath(
      Path()
        ..moveTo(d * 0.06, -d * 0.10)
        ..cubicTo(d * 0.34, d * 0.42, d * 0.26, d * 1.10, d * 0.06, d * 1.44),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = d * 0.018
        ..strokeCap = StrokeCap.round
        ..color = _skinShade.withValues(alpha: 0.40),
    );

    final femur = d * p.limbToHead;
    if (femur > 0) {
      // Two legs, the far one behind in shade: hip, knee, shin, foot. A foetus
      // folds its legs up toward the belly, so the knee comes forward and the
      // foot tucks back under, and drawing only one leg makes it a flipper.
      void leg(Offset hip, Offset knee, Offset ankle, Color colour, double width) {
        final path = Path()
          ..moveTo(hip.dx, hip.dy)
          ..quadraticBezierTo(
            (hip.dx + knee.dx) / 2 + femur * 0.10, (hip.dy + knee.dy) / 2 - femur * 0.08,
            knee.dx, knee.dy,
          )
          ..quadraticBezierTo(
            (knee.dx + ankle.dx) / 2 + femur * 0.06, (knee.dy + ankle.dy) / 2 + femur * 0.10,
            ankle.dx, ankle.dy,
          );
        // The edge, then the limb on top of it: the same line the torso and the
        // head carry, and the only way a stroked limb can have one without
        // being redrawn as a shape at every week.
        canvas.drawPath(path, Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = width + d * 0.016
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = _ink.withValues(alpha: 0.62));
        canvas.drawPath(path, Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = colour);
      }

      final farHip = Offset(d * 0.24, d * 1.30);
      leg(farHip, farHip + Offset(-femur * 0.58, -femur * 0.56), farHip + Offset(-femur * 0.24, femur * 0.24), _skinShade.withValues(alpha: 0.85), limbWidth * 0.92);
      final nearHip = Offset(d * 0.10, d * 1.36);
      final knee = nearHip + Offset(-femur * 0.66, -femur * 0.62);
      final ankle = nearHip + Offset(-femur * 0.30, femur * 0.22);
      leg(nearHip, knee, ankle, _skin, limbWidth);
      // The foot: a sole with toes, turned in toward the other foot.
      canvas.save();
      canvas.translate(ankle.dx - femur * 0.06, ankle.dy + femur * 0.04);
      canvas.rotate(-0.55);
      canvas.drawOval(
        Rect.fromCenter(
            center: Offset.zero,
            width: femur * 0.40 + d * 0.016,
            height: femur * 0.22 + d * 0.016),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = d * 0.016
          ..color = _ink.withValues(alpha: 0.62),
      );
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: femur * 0.40, height: femur * 0.22),
        skin,
      );
      for (var i = 0; i < 4; i++) {
        canvas.drawCircle(
          Offset(-femur * 0.12 + i * femur * 0.08, -femur * 0.08),
          femur * 0.032,
          Paint()..color = _skinShade,
        );
      }
      canvas.restore();

      // The arms: the far one up to the chin, the near one folded across the
      // chest with the hand resting below the opposite shoulder. Each is a
      // single bent limb with a hand at the end, not a ring around the body.
      final farShoulder = Offset(-d * 0.06, d * 0.04);
      final farElbow = farShoulder + Offset(-femur * 0.34, femur * 0.16);
      final farHand = farShoulder + Offset(-femur * 0.44, -femur * 0.22);
      leg(farShoulder, farElbow, farHand, _skinShade, limbWidth * 0.92);
      canvas.drawCircle(farHand, limbWidth * 0.52 + d * 0.008,
          Paint()..color = _ink.withValues(alpha: 0.45));
      canvas.drawCircle(farHand, limbWidth * 0.52, Paint()..color = _skinShade);

      final nearShoulder = Offset(d * 0.10, d * 0.22);
      final nearElbow = nearShoulder + Offset(-femur * 0.40, femur * 0.20);
      final nearHand = nearShoulder + Offset(-femur * 0.42, -femur * 0.10);
      leg(nearShoulder, nearElbow, nearHand, _skin, limbWidth);
      canvas.drawCircle(nearHand, limbWidth * 0.56 + d * 0.008,
          Paint()..color = _ink.withValues(alpha: 0.45));
      canvas.drawCircle(nearHand, limbWidth * 0.56, skin);
    }

    // The shoulders, so the head sits on a body rather than on top of a bean.
    canvas.drawPath(
      Path()
        ..moveTo(-d * 0.30, -d * 0.14)
        ..quadraticBezierTo(-d * 0.16, -d * 0.34, -d * 0.02, -d * 0.34),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = d * 0.11
        ..strokeCap = StrokeCap.round
        ..color = _skin,
    );

    // The head: a ball, a jaw shadow, an ear, a cheek.
    final headCentre = Offset(-d * 0.14, -d * 0.62);
    final headR = d * 0.50;
    canvas.drawCircle(headCentre, headR, skin);
    // The same edge the torso carries, for the same reason: the head is the
    // largest pale area in the drawing and the one that disappears first.
    canvas.drawCircle(
      headCentre,
      headR,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = d * 0.016
        ..color = _ink.withValues(alpha: 0.62),
    );
    canvas.drawArc(
      Rect.fromCircle(center: headCentre, radius: headR * 0.97),
      math.pi * 0.10,
      math.pi * 0.62,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = headR * 0.14
        ..color = _skinShade.withValues(alpha: 0.40),
    );
    canvas.drawCircle(
      headCentre + Offset(headR * 0.02, headR * 0.52),
      headR * 0.12,
      Paint()..color = _skinShade,
    );
    canvas.drawCircle(
      headCentre + Offset(-headR * 0.44, headR * 0.34),
      headR * 0.16,
      Paint()..color = _blush.withValues(alpha: 0.45),
    );

    _face(canvas, headCentre, headR, p);

    // The cord: from the umbilicus, in the middle of the abdomen, out to the
    // placenta. It sways half a beat behind the body, and it is drawn last so
    // it passes in front of both arms.
    final sway = math.sin((t - 0.15) * 2 * math.pi) * d * 0.10;
    final cord = Path()
      ..moveTo(d * 0.02, d * 0.66)
      ..cubicTo(
        d * 0.95, d * 0.70 + sway,
        d * 0.35, -d * 0.50 - sway,
        d * 1.16, -d * 1.00,
      );
    canvas.drawPath(
      cord,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = d * 0.085
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFFE9C9B7),
    );
    canvas.drawPath(
      cord,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = d * 0.085
        ..strokeCap = StrokeCap.round
        ..color = feel.withValues(alpha: 0.16),
    );
    canvas.drawCircle(Offset(d * 0.02, d * 0.66), d * 0.05, Paint()..color = _skinShade);

    // The heart: a glow that opens on the beat.
    final beat = heartbeat(t);
    canvas.drawCircle(
      Offset(d * 0.04, d * 0.34),
      d * (0.22 + 0.16 * beat),
      Paint()..color = _blush.withValues(alpha: 0.08 + 0.14 * beat),
    );
    canvas.drawCircle(
      Offset(d * 0.04, d * 0.34),
      d * (0.05 + 0.03 * beat),
      Paint()..color = const Color(0xFFD8706A).withValues(alpha: 0.40 + 0.35 * beat),
    );
  }


  /// The early figure: a head, a comma, buds, and the cord.
  ///
  /// Proportions are the first-trimester ones the table already carries: the
  /// head is one head width across and the crown-to-rump length is a little
  /// over one and a half head widths, because at eight weeks the head is close
  /// to half the length of the whole embryo. The limb buds are placed where the
  /// limbs will be, at the flanks, and drawn as paddles with no joints, because
  /// at this age there are no joints to draw.
  void _embryo(Canvas canvas, double d, FetalProportion p) {
    // The comma: from behind the head, down the back, round the rump and up the
    // belly to under the chin. Wider at the head, tapering to a tail, and curled
    // so it reads as a thing in fluid rather than a shape lying flat.
    final body = Path()
      ..moveTo(-d * 0.30, -d * 0.24)
      ..cubicTo(d * 0.34, -d * 0.30, d * 0.52, d * 0.34, d * 0.34, d * 0.86)
      ..cubicTo(d * 0.24, d * 1.18, -d * 0.02, d * 1.30, -d * 0.16, d * 1.06)
      ..cubicTo(-d * 0.30, d * 0.82, -d * 0.30, d * 0.30, -d * 0.30, -d * 0.24)
      ..close();
    canvas.drawPath(
      body,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_skin, _skinShade],
        ).createShader(body.getBounds()),
    );

    // The tail, a taper rather than a line.
    canvas.drawPath(
      Path()
        ..moveTo(-d * 0.10, d * 1.14)
        ..quadraticBezierTo(d * 0.02, d * 1.34, d * 0.22, d * 1.30)
        ..quadraticBezierTo(d * 0.06, d * 1.22, -d * 0.02, d * 1.08)
        ..close(),
      Paint()..color = _skinShade,
    );

    // The limb buds: four paddles, the far pair in shade, no elbows or knees.
    void bud(Offset at, double radius, Color colour) {
      canvas.drawOval(
        Rect.fromCenter(center: at, width: radius * 2.1, height: radius * 1.6),
        Paint()..color = colour,
      );
    }

    bud(Offset(d * 0.26, d * 0.08), d * 0.085, _skinShade);
    bud(Offset(d * 0.24, d * 0.74), d * 0.085, _skinShade);
    bud(Offset(d * 0.34, d * 0.12), d * 0.095, _skin);
    bud(Offset(d * 0.32, d * 0.80), d * 0.095, _skin);

    // The head: one ball, no jaw, no ear, no face. At this age the head is
    // half the embryo and the face is not yet a face.
    final headCentre = Offset(-d * 0.20, -d * 0.66);
    final headR = d * 0.54;
    canvas.drawCircle(
      headCentre,
      headR,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.4),
          colors: [_skin, _skinShade],
        ).createShader(Rect.fromCircle(center: headCentre, radius: headR)),
    );

    // The cord, from the belly to the placenta, swaying behind the body.
    final sway = math.sin((t - 0.15) * 2 * math.pi) * d * 0.10;
    final cord = Path()
      ..moveTo(d * 0.20, d * 0.66)
      ..cubicTo(d * 1.00, d * 0.70 + sway, d * 0.40, -d * 0.50 - sway, d * 1.16, -d * 1.00);
    canvas.drawPath(
      cord,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = d * 0.07
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFFE9C9B7),
    );
    canvas.drawCircle(Offset(d * 0.20, d * 0.66), d * 0.045, Paint()..color = _skinShade);

    // The heart, which at this age is the thing that is unmistakably there.
    final beat = heartbeat(t);
    canvas.drawCircle(
      Offset(d * 0.02, d * 0.40),
      d * (0.20 + 0.14 * beat),
      Paint()..color = _blush.withValues(alpha: 0.08 + 0.14 * beat),
    );
    canvas.drawCircle(
      Offset(d * 0.02, d * 0.40),
      d * (0.05 + 0.03 * beat),
      Paint()..color = const Color(0xFFD8706A).withValues(alpha: 0.40 + 0.35 * beat),
    );
  }

  /// The face: two shut lids before 26 weeks, open eyes after, and a small nose
  /// and mouth either way. One long lid across the head reads as a scar, which
  /// is the fault this replaces.
  void _face(Canvas canvas, Offset c, double r, FetalProportion p) {
    final lid = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.055
      ..strokeCap = StrokeCap.round
      ..color = _ink.withValues(alpha: 0.70);
    final eyeY = c.dy + r * 0.02;
    final nearX = c.dx - r * 0.34;
    final farX = c.dx + r * 0.04;
    if (p.eyesOpen) {
      for (final x in [nearX, farX]) {
        canvas.drawCircle(Offset(x, eyeY), r * 0.075, Paint()..color = _ink);
        canvas.drawCircle(Offset(x - r * 0.02, eyeY - r * 0.025), r * 0.028, Paint()..color = Colors.white);
      }
    } else {
      // Two short lids, each a shallow curve the width of an eye.
      for (final x in [nearX, farX]) {
        canvas.drawPath(
          Path()
            ..moveTo(x - r * 0.11, eyeY)
            ..quadraticBezierTo(x, eyeY + r * 0.07, x + r * 0.11, eyeY),
          lid,
        );
      }
    }

    // Below fourteen weeks the face is not drawn: a nose and a mouth at that
    // size are two marks on a ball, and the head is the whole of what there is
    // to see.
    if (week < 14) return;

    // The nose: a small hook, and the mouth: a short line with a lip.
    canvas.drawPath(
      Path()
        ..moveTo(c.dx - r * 0.22, eyeY + r * 0.22)
        ..quadraticBezierTo(c.dx - r * 0.14, eyeY + r * 0.30, c.dx - r * 0.22, eyeY + r * 0.36),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.04
        ..strokeCap = StrokeCap.round
        ..color = _ink.withValues(alpha: 0.50),
    );
    canvas.drawPath(
      Path()
        ..moveTo(c.dx - r * 0.34, eyeY + r * 0.56)
        ..quadraticBezierTo(c.dx - r * 0.20, eyeY + r * 0.62, c.dx - r * 0.06, eyeY + r * 0.54),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.045
        ..strokeCap = StrokeCap.round
        ..color = _blush.withValues(alpha: 0.9),
    );
  }

  @override
  bool shouldRepaint(WombFigure old) =>
      old.t != t ||
      old.week != week ||
      old.primary != primary ||
      old.feel != feel ||
      old.ground != ground;
}
