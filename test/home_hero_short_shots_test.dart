// The home hero on the short phone, both languages at 100%: 320x568 is the
// screen the fold is measured against, and the hero is the element that gives
// up height on it. The frame is here so the drawing that comes out of the
// self-sizing rule can be looked at rather than only measured.
//
//   flutter test --update-goldens test/home_hero_short_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/home_hero.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';

import 'support/hero_copy.dart';

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
    if (icons.existsSync()) {
      await (FontLoader('MaterialIcons')
            ..addFont(Future.value(ByteData.view(icons.readAsBytesSync().buffer))))
          .load();
    }
  }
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

Widget _page(String lang, double scale, int weekIndex) => MaterialApp(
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
      home: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
          children: [
            HomeHero(
              week: spec.weeks[weekIndex].weekNumber,
              startedOn: DateTime(2026, 6, 12),
              copy: heroCopy(lang, weekIndex),
              onOpenWeek: () {},
              onLog: () {},
              onKicks: () {},
              onAppointments: () {},
              onAllTools: () {},
              onCall: () {},
            ),
          ],
        ),
      ),
    );

void main() {
  setUpAll(_loadFonts);
  setUp(() => artMotionPausedForTests = true);
  setUpAll(() => goldenFileComparator = _RecordOnly());

  for (final lang in ['en', 'ar']) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('hero on a 320x568 phone, $lang at ${scale}x', (tester) async {
        tester.view.physicalSize = const Size(320 * 2, 568 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_page(lang, scale, 22));
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull);
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile(
            'shots/art/home_hero_320_$lang${scale == 2.0 ? '_200' : ''}.png',
          ),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }
}
