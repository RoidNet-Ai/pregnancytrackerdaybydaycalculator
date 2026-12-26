// The app bar title has to be whole, not merely free of an overflow exception.
//
// A title too wide for the bar is clipped, and a clipped glyph throws nothing:
// no exception, no debug stripe. The assertion is therefore about the paragraph
// itself - it must be laid out at its full intrinsic width - rather than about
// anything being thrown, and it finds the title by its text rather than by the
// widget that wraps it, so it keeps working whichever widget that is.
//
// Measured on the home screen at 390 dp, Arabic, before the title became the
// live listing's own name: the old name fitted at 1.0x and 1.3x and was cut at
// 1.5x and 2.0x, laid out at 194.9 dp against a larger natural width. The name
// is longer now, so the bar lays the title out at its intrinsic width and
// scales the whole thing down (FittedBox in home_page.dart) instead of letting
// the paragraph clip. Those numbers are not re-measured for the new name; the
// assertion below is what has to hold either way.
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/home_page.dart';

void main() {
  // The name is not a taste question in this app: it is the live Play listing's
  // own title, and 10,000+ installs already know it by that name. A rename in
  // the repo without a rename on the listing is two names for one app, so this
  // test pins the listing's title rather than trusting whoever edits the spec.
  test('the app carries the live listing title, verbatim', () {
    expect(spec.nameEn, 'Pregnancy Tracker & Bump Baby');
    expect(spec.nameAr, 'متابعة الحمل يوم بيوم | حملي');
    // Play allows 30 characters for an app name. Both fit, and a future edit
    // that pushes either over the limit fails here rather than in Play Console.
    expect(spec.nameEn.length, lessThanOrEqualTo(30));
    expect(spec.nameAr.length, lessThanOrEqualTo(30));
  });

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final loader = FontLoader('Almarai');
    for (final f in ['assets/fonts/almarai/Almarai-Regular.ttf',
                     'assets/fonts/almarai/Almarai-Bold.ttf']) {
      loader.addFont(
          Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
    }
    await loader.load();
  });

  for (final lang in ['ar', 'en']) {
    for (final scale in [1.0, 1.3, 1.5, 2.0]) {
      testWidgets('the home title is whole at ${scale}x in $lang',
          (tester) async {
        final size = const Size(390, 844);
        tester.view.physicalSize = size * 3;
        tester.view.devicePixelRatio = 3.0;
        addTearDown(tester.view.reset);
        SharedPreferences.setMockInitialValues({
          'onboarded': true,
          'locale': lang,
          'flags': '{}',
        });
        final state = AppState();
        await state.load();
        await tester.pumpWidget(MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: buildTheme(spec).copyWith(
              textTheme: buildTheme(spec).textTheme.apply(fontFamily: 'Almarai')),
          home: MediaQuery(
            data:
                MediaQueryData(size: size, textScaler: TextScaler.linear(scale)),
            child: Directionality(
              textDirection:
                  lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              child: HomePage(state: state),
            ),
          ),
        ));
        await tester.pump(const Duration(milliseconds: 300));
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump();
        });

        final name = spec.name(lang);
        // Only the bar's own title: the app name also appears inside page
        // content, where it is wrapped rather than cut and where a different
        // width is correct.
        final inBar = find.descendant(
            of: find.byType(AppBar), matching: find.byType(RichText));
        final titles = <RenderParagraph>[];
        for (final p in tester.renderObjectList<RenderParagraph>(inBar)) {
          if (p.text.toPlainText() == name) titles.add(p);
        }
        expect(titles, isNotEmpty, reason: 'the app title is not on screen');
        for (final p in titles) {
          final natural = p.getMaxIntrinsicWidth(double.infinity);
          expect(p.size.width, closeTo(natural, 0.5),
              reason: 'the title was laid out at ${p.size.width} instead of its '
                  'full $natural - part of it is cut off');
        }
      });
    }
  }
}
