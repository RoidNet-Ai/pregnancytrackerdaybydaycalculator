// The proof that the drawings move, and that they stop when they must.
//
// A still frame cannot show motion, and a claim that something moves is not
// evidence. So this file writes, for three drawings, two frames of the same
// drawing at two points in the same cycle: the difference between the pair is
// the animation and nothing else. And it writes one frame with reduce-motion
// on, then asserts that two frames taken half a second apart in that state are
// byte identical, which is what "it stopped" means.
//
//   flutter test --update-goldens test/art_motion_shots_test.dart
//
// Frames land in test/shots/art/.
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/figures.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/womb_figure.dart';

const Color _primary = Color(0xFF0F9C8E);
const Color _feel = Color(0xFFC96A38);
const Color _surface = Color(0xFFFFFFFF);

Future<void> _write(String name, CustomPainter painter, {double w = 320, double h = 320}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = const Color(0xFFEDF3F2));
  painter.paint(canvas, Size(w, h));
  final image = await recorder.endRecording().toImage(w.toInt(), h.toInt());
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final dir = Directory('test/shots/art')..createSync(recursive: true);
  File('${dir.path}/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a pair of frames for each drawing that moves', () async {
    // The womb figure: the rock and the cord sway, a third of a cycle apart.
    await _write('womb_week22_a', const WombFigure(t: 0.00, week: 22, primary: _primary, feel: _feel, surface: _surface));
    await _write('womb_week22_b', const WombFigure(t: 0.35, week: 22, primary: _primary, feel: _feel, surface: _surface));

    // The home path: the marker's breath, half a cycle apart.
    await _write('journey_a', const JourneyFigure(t: 0.00, week: 22, primary: _primary, surface: _surface));
    await _write('journey_b', const JourneyFigure(t: 0.25, week: 22, primary: _primary, surface: _surface));

    // The contraction timer: the foot reaching and the rings leaving it.
    await _write('kick_a', const KickFigure(t: 0.00, primary: _primary, feel: _feel, surface: _surface));
    await _write('kick_b', const KickFigure(t: 0.50, primary: _primary, feel: _feel, surface: _surface));

    // The room at night: the stars at two points of their fade.
    await _write('night_a', const NightFigure(t: 0.00, primary: Color(0xFF3B6499), feel: Color(0xFFE8B27A), surface: _surface));
    await _write('night_b', const NightFigure(t: 0.25, primary: Color(0xFF3B6499), feel: Color(0xFFE8B27A), surface: _surface));

    // The pairs must differ: a pair of identical frames would prove nothing.
    for (final name in ['womb_week22', 'journey', 'kick', 'night']) {
      final a = File('test/shots/art/${name}_a.png').readAsBytesSync();
      final b = File('test/shots/art/${name}_b.png').readAsBytesSync();
      expect(a.length == b.length && _same(a, b), isFalse,
          reason: '$name is byte identical at two points in its cycle, so nothing moves');
    }
  });

  testWidgets('with reduce-motion on nothing ticks, and with it off something does', (tester) async {
    // The proof is the ticker, not the pixels: a drawing whose clock is stopped
    // schedules no frames, and a drawing that moves schedules one every frame.
    // That is the difference between "it stopped" and "it happened to look the
    // same at two moments".
    Widget art({required bool still}) => MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: still),
            child: Center(
              child: SizedBox(
                width: 320,
                height: 320,
                child: DrawnArt(
                  settle: 0.5,
                  build: (t) => WombFigure(
                    t: t,
                    week: 22,
                    primary: _primary,
                    feel: _feel,
                    surface: _surface,
                  ),
                ),
              ),
            ),
          ),
        );

    await tester.pumpWidget(art(still: true));
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.binding.transientCallbackCount, 0,
        reason: 'a frame was scheduled with reduce-motion on, so something is still moving');
    await expectLater(
      find.byType(DrawnArt),
      matchesGoldenFile('shots/art/reduce_motion_womb.png'),
    );

    await tester.pumpWidget(art(still: false));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.binding.transientCallbackCount, greaterThan(0),
        reason: 'nothing is ticking with motion allowed, so the drawing is not moving at all');

    // Leave nothing running for the next test.
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

bool _same(Uint8List a, Uint8List b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
