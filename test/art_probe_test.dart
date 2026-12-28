import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/figures.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/womb_figure.dart';

Future<void> _shot(String name, CustomPainter p, {double w = 320, double h = 320}) async {
  final rec = ui.PictureRecorder();
  final canvas = Canvas(rec);
  canvas.drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = const Color(0xFFEDF3F2));
  p.paint(canvas, Size(w, h));
  final img = await rec.endRecording().toImage(w.toInt(), h.toInt());
  final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
  Directory('/tmp/art').createSync(recursive: true);
  File('/tmp/art/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const primary = Color(0xFF0F9C8E);
  const feel = Color(0xFFC96A38);
  const surface = Color(0xFFFFFFFF);

  test('womb figure probe', () async {
    for (final week in [8, 22, 36]) {
      await _shot('womb_${week}_t0', WombFigure(t: 0, week: week, primary: primary, feel: feel, surface: surface));
      await _shot('womb_${week}_t35', WombFigure(t: 0.35, week: week, primary: primary, feel: feel, surface: surface));
    }
  });

  test('small figures probe', () async {
    await _shot('journey_t0', JourneyFigure(t: 0, week: 22, primary: primary, surface: surface));
    await _shot('journey_t35', JourneyFigure(t: 0.35, week: 22, primary: primary, surface: surface));
    await _shot('calendar_t0', CalendarFigure(t: 0, primary: primary, feel: feel, surface: surface));
    await _shot('kick_t25', KickFigure(t: 0.25, primary: primary, feel: feel, surface: surface));
    await _shot('kick_t75', KickFigure(t: 0.75, primary: primary, feel: feel, surface: surface));
    await _shot('weight_t0', WeightFigure(t: 0, primary: primary, feel: feel, surface: surface));
    await _shot('appointment_t30', AppointmentFigure(t: 0.30, primary: primary, feel: feel, surface: surface));
    await _shot('cot_t0', CotFigure(t: 0, primary: primary, feel: feel, surface: surface));
    await _shot('night_t0', NightFigure(t: 0, primary: const Color(0xFF3B6499), feel: const Color(0xFFE8B27A), surface: surface));
  });
}
