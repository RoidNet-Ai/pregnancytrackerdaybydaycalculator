// How tall the home screen is against the screen it is shown on.
//
// The owner's rule is that one page is one screen: what the page is for is
// above the fold, and nothing important is below it. "It looks fine" is not a
// measurement, so this file measures, at the three text scales the app is
// reviewed at (100%, 130%, 200%) and in both languages, on the smallest
// phones we care about:
//
//   * content height against the viewport height, from the scrollable itself
//   * the bottom edge of the week's drawing, which is the thing that must not
//     fall below the fold
//   * which named blocks start below the fold
//
// It prints one line per combination and never fails on a number: the numbers
// are the result, and a test that asserts them would be a test that has to be
// edited every time a line of copy changes. The overflow checks live in
// layout_sweep_test.dart.
//
//   flutter test test/home_fold_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/home_hero.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/l10n/strings.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/home_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';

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

Widget _page(AppState state, String lang, double scale, Size size) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: lang),
      locale: Locale(lang),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => MediaQuery(
        data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale)),
        child: Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: HomePage(state: state),
    );

/// The bottom edge of the first widget matching [finder], or -1 when the page
/// does not carry it at all (a block that is absent is not below the fold).
double _bottom(WidgetTester tester, Finder finder) {
  if (finder.evaluate().isEmpty) return -1;
  return tester.getBottomLeft(finder.first).dy;
}

void main() {
  setUpAll(_loadFonts);
  setUp(() => artMotionPausedForTests = true);

  // The smallest phones worth caring about: an iPhone SE first generation
  // (320 x 568) and the common small Android (360 x 640). A taller phone only
  // ever helps, so these are the numbers that decide the layout.
  const screens = <String, Size>{
    '320x568': Size(320, 568),
    '360x640': Size(360, 640),
  };

  for (final screen in screens.entries) {
    for (final lang in ['en', 'ar']) {
      for (final scale in [1.0, 1.3, 2.0]) {
        testWidgets('fold ${screen.key} $lang ${scale}x', (tester) async {
          tester.view.physicalSize = screen.value;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.reset);

          SharedPreferences.setMockInitialValues({
            'onboarded': true,
            'locale': lang,
            'flags': '{}',
          });
          final state = AppState();
          await state.load();
          // A due date, because the drawn week is the thing that must be above
          // the fold and it only exists once there is a date to count from.
          await state.setDateFlag(kDueDateKey, DateTime(2027, 5, 9));

          await tester.pumpWidget(_page(state, lang, scale, screen.value));
          await tester.pump(const Duration(milliseconds: 300));

          final viewport = screen.value.height;
          final scrollable = tester.state<ScrollableState>(find.byType(Scrollable).first);

          final drawing = _bottom(
            tester,
            find.descendant(of: find.byType(HomeHero), matching: find.byType(DrawnArt)),
          );
          final landmarks = <String, double>{
            'drawing': drawing,
            'log_tile': _bottom(tester, find.text(t('home_log_today', lang))),
            'progress': _bottom(tester, find.text(t('your_progress', lang))),
            'quick_actions': _bottom(tester, find.text(t('quick_actions', lang))),
            'start_here': _bottom(tester, find.text(t('start_here', lang))),
            'hero': _bottom(tester, find.byType(HomeHero)),
            'offline_note': _bottom(tester, find.text(t('offline_note', lang))),
            // Named, not derived: the door a woman in trouble has to reach, and
            // the navigation line under it. The door's own bottom edge used to
            // be arithmetic from the hero's, which is a hypothesis wearing a
            // number's clothes.
            'call_door': _bottom(tester, find.text(t('home_call_line', lang))),
            'all_tools': _bottom(tester, find.text(t('home_all_tools', lang))),
            'example': _bottom(tester, find.text(t('example_title', lang))),
          };
          // Then the height, and only after scrolling to the end: a ListView
          // lays out only what is near the viewport, so maxScrollExtent is an
          // estimate built from the children it has, and one very tall child
          // makes that estimate wildly wrong. Read before every child is built,
          // it reported a page four times taller than it is.
          await tester.drag(find.byType(ListView).first, const Offset(0, -20000));
          await tester.pump();
          final content =
              scrollable.position.maxScrollExtent + scrollable.position.viewportDimension;
          final below = landmarks.entries
              .where((e) => e.value >= 0 && e.value > viewport)
              .map((e) => e.key)
              .join(',');

          print('MEASURE screen=${screen.key} lang=$lang scale=$scale '
              'viewport=${viewport.toStringAsFixed(0)} '
              'content=${content.toStringAsFixed(0)} '
              'ratio=${(content / viewport).toStringAsFixed(2)} '
              'drawing_bottom=${drawing.toStringAsFixed(0)} '
              'drawing_fits=${drawing >= 0 && drawing <= viewport} '
              'below_fold=[${below.isEmpty ? 'none' : below}] '
              'landmarks=${landmarks.entries.where((e) => e.value >= 0).map((e) => '${e.key}:${e.value.toStringAsFixed(0)}').join(' ')}');
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox.shrink());
        });
      }
    }
  }
}
