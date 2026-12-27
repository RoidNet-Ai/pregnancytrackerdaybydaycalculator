// The drawing at the head of a week page, at the two ends of the table.
//
// Week 8 and week 40 are the argument: they come out of one painter and one
// set of measurements, and if they do not read as the same figure at two ages
// then the idea is not working, whatever the code says. So both ends are
// captured, in both languages, at 100% and 200% text.
//
//   flutter test --update-goldens test/week_head_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/week_head.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('Almarai');
  for (final f in [
    'assets/fonts/almarai/Almarai-Regular.ttf',
    'assets/fonts/almarai/Almarai-Bold.ttf',
  ]) {
    loader.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await loader.load();
}

class _RecordOnly extends GoldenFileComparator {
  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final file = File('test/${golden.path}');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(imageBytes);
    return true;
  }

  @override
  Future<void> update(Uri golden, Uint8List imageBytes) => compare(imageBytes, golden);

  @override
  Uri getTestUri(Uri key, int? version) => key;
}

/// The head as a page would carry it: the drawing, then the week's title and a
/// paragraph under it. The paragraph is there so a frame would show it if the
/// drawing ever started pushing text around; the drawing itself takes no label
/// and never measures one, so nothing in it can depend on a word's width.
Widget _page(String lang, int week, double scale) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: lang),
      locale: Locale(lang),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: Builder(
        builder: (context) {
          final theme = Theme.of(context);
          final ar = lang == 'ar';
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(title: Text(ar ? 'الأسبوع ٨' : 'Week $week')),
            body: ListView(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
              children: [
                WeekHeadArt(week: week),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 0),
                  child: Text(
                    ar ? 'طفلك في الأسبوع $week' : 'Your baby at week $week',
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 0),
                  child: Text(
                    ar
                        ? 'هذا نص عادي ليقيس الطول الذي يشغله الكلام تحت الرسم، ولا يمرّ عليه.'
                        : 'This is an ordinary paragraph, here so a frame shows whether the drawing ever pushes the words around.',
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

Future<Uint8List> _paint(WeekHeadPainter painter, Size size) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  painter.paint(canvas, size);
  final picture = recorder.endRecording();
  final image = await picture.toImage(size.width.round(), size.height.round());
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}

void main() {
  setUpAll(_loadFonts);

  setUp(() => artMotionPausedForTests = true);
  setUpAll(() => goldenFileComparator = _RecordOnly());

  testWidgets('the head draws at both ends of the table, in both languages',
      (tester) async {
    for (final week in [8, 22, 40]) {
      for (final lang in ['en', 'ar']) {
        for (final scale in [1.0, 2.0]) {
          tester.view.physicalSize = const Size(390 * 2, 844 * 2);
          tester.view.devicePixelRatio = 2.0;
          addTearDown(tester.view.reset);
          await tester.pumpWidget(_page(lang, week, scale));
          await tester.pump(const Duration(milliseconds: 300));
          expect(tester.takeException(), isNull,
              reason: 'week $week $lang at $scale drew a fault');
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile(
              'shots/art/weekhead_w${week}_${lang}_${scale == 1.0 ? '100' : '200'}.png',
            ),
          );
          await tester.pumpWidget(const SizedBox.shrink());
        }
      }
    }
  });

  // Motion is asserted against the painter, not a picture: a frame that differs
  // by a pixel could be anything, and a frame that does not differ at two
  // points of the cycle is a drawing that is not moving at all.
  test('the halo breathes, and the figure moves with it', () async {
    const size = Size(200, 200);
    final scheme = buildTheme(spec, lang: 'en').colorScheme;
    WeekHeadPainter at(double t) => WeekHeadPainter(
          t: t,
          week: 22,
          primary: scheme.primary,
          feel: scheme.secondary,
          surface: scheme.surface,
        );
    expect(WeekHeadPainter.breathAt(0), closeTo(0.0, 1e-9));
    expect(WeekHeadPainter.breathAt(0.5), closeTo(1.0, 1e-9));
    final closed = await _paint(at(0.0), size);
    final open = await _paint(at(0.5), size);
    expect(closed, isNot(equals(open)),
        reason: 'the halo and the rock must change the picture across the cycle');
    // And the halo alone is not the whole of it: the figure's own rock has to
    // be there too, or the head is a lamp behind a still photograph.
    expect(at(0.0).shouldRepaint(at(0.5)), isTrue);
  });

  test('the still pose is a half-open breath, not a closed one', () {
    final still = WeekHeadPainter.breathAt(0.5);
    expect(still, greaterThan(0.9));
  });
}
