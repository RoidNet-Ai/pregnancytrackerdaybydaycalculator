// The hero fits itself to the screen: a string that grows a line costs the
// drawing a line, rather than pushing the safety door off the first screen.
//
// This is the behaviour, not the measurement: it builds the hero with a
// deliberately long sentence on the short phone and asserts that the hero stays
// inside its budget and that the drawing is what gave way.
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
  final loader = FontLoader('Almarai');
  for (final f in [
    'assets/fonts/almarai/Almarai-Regular.ttf',
    'assets/fonts/almarai/Almarai-Bold.ttf',
  ]) {
    loader.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await loader.load();
}

Widget _hero(String lang, String sentence) => MaterialApp(
      theme: buildTheme(spec, lang: lang),
      locale: Locale(lang),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(
        appBar: AppBar(title: const Text('home')),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
          children: [
            HomeHero(
              week: 23,
              startedOn: DateTime(2026, 6, 12),
              copy: HomeHeroCopy(
                weekLabel: heroCopy(lang, 22).weekLabel,
                artLabel: heroCopy(lang, 22).artLabel,
                title: heroCopy(lang, 22).title,
                sentence: sentence,
                logToday: heroCopy(lang, 22).logToday,
                kicks: heroCopy(lang, 22).kicks,
                appointments: heroCopy(lang, 22).appointments,
                allTools: heroCopy(lang, 22).allTools,
                callLine: heroCopy(lang, 22).callLine,
              ),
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

double _height(WidgetTester tester, Finder f) => tester.getSize(f).height;

void main() {
  setUpAll(_loadFonts);
  setUp(() => artMotionPausedForTests = true);

  for (final lang in ['en', 'ar']) {
    testWidgets('a longer sentence costs the drawing, not the door ($lang)',
        (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final short = heroCopy(lang, 22).sentence;
      await tester.pumpWidget(_hero(lang, short));
      await tester.pump(const Duration(milliseconds: 300));
      final shortHero = _height(tester, find.byType(HomeHero));
      final shortArt = _height(tester, find.byType(DrawnArt));
      expect(tester.takeException(), isNull);

      // Four extra lines at body size, which is what a longer sentence costs.
      await tester.pumpWidget(_hero(lang, List.filled(4, short).join(' ')));
      await tester.pump(const Duration(milliseconds: 300));
      final longHero = _height(tester, find.byType(HomeHero));
      final longArt = _height(tester, find.byType(DrawnArt));
      expect(tester.takeException(), isNull);

      print('FIT $lang shortHero=$shortHero longHero=$longHero '
          'shortArt=$shortArt longArt=$longArt budget=${568 - HomeHero.pageChrome}');

      // With the app's own words the hero stays inside the screen it is given.
      expect(shortHero, lessThanOrEqualTo(568 - HomeHero.pageChrome));
      // A sentence four times as long costs the drawing, not the doors.
      expect(longArt, lessThan(shortArt),
          reason: 'the drawing is the child that gives way');
      expect(longArt, greaterThanOrEqualTo(96),
          reason: 'and it never shrinks below its floor');
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
