// The frames this app is judged by.
//
// Every screenshot that reaches a person - the store set, the report to the
// owner, the review of a redesign - is produced here rather than by hand, so the
// picture is the app and not a mock of it. Run:
//
//   flutter test --update-goldens test/screens_shots_test.dart
//
// and the PNGs land in test/shots/. They are written at 2x on a 390x844 logical
// screen, which is the size of the phone most of these are read on.
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import 'support/icon_font.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/clock.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/guide/guide_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/home_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/log/log_steps_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/onboarding/onboarding_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/week/all_weeks_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/week/week_cards_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/week/week_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('Almarai');
  for (final f in [
    'assets/fonts/almarai/Almarai-Regular.ttf',
    'assets/fonts/almarai/Almarai-Bold.ttf',
  ]) {
    loader.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await loader.load();

  // The icon font lives in the SDK rather than in the app, so a capture run
  // does not get it for free and every icon draws as an empty square. It used to
  // be skipped quietly when the SDK could not be found, which recorded frames
  // full of squares and passed; loadIconFont throws instead.
  await loadIconFont();
}

Future<AppState> _state({
  required String locale,
  bool onboarded = true,
  int weeksPregnantNow = 21,
}) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': onboarded,
    'locale': locale,
    'flags': '{}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
  if (weeksPregnantNow > 0) {
    // A due date that puts her in the week asked for, counted the way the app
    // counts: the due date is 280 days from the first day of the last period.
    // Pinned clock (see main): the frame prints the due date and the days
    // to it, so a due date taken from the real clock goes red tomorrow.
    final due = appNow().add(Duration(days: 280 - weeksPregnantNow * 7));
    await state.setDateFlag(kDueDateKey, due);
  }
  return state;
}

Widget _app(AppState state, Widget home, {AppPalette? palette, double textScale = 1.0}) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec,
          lang: state.locale.languageCode, palette: palette ?? AppPalette.aqua),
      locale: state.locale,
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => MediaQuery(
        // The text scale is set here rather than by the platform, so a capture
        // at 200% is the same capture on every machine.
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
        child: Directionality(
          textDirection:
              state.locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: home,
    );

Future<void> _shoot(WidgetTester tester, Widget app, String name) async {
  tester.view.physicalSize = const Size(390 * 2, 844 * 2);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(app);
  // A golden is painted in the frame it is captured in, and an asset image
  // decodes on a later one. Without this the size illustrations capture as
  // empty boxes, which is the one thing a capture of this screen must never
  // do. precacheImage fills the same cache the Image widget reads from. The
  // intro panels are drawn in code and need nothing here.
  await tester.runAsync(() async {
    final context = tester.element(find.byType(MaterialApp));
    for (final asset in const [
      'assets/size/carrot.webp',
      'assets/size/lemon.webp',
      'assets/size/avocado.webp',
    ]) {
      await precacheImage(AssetImage(asset), context);
    }
  });
  await tester.pump(const Duration(milliseconds: 400));
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('shots/$name.png'),
  );
}

/// Scroll the screen that is already on the tester and capture what came up.
Future<void> _shootLower(WidgetTester tester, String name) async {
  await tester.drag(find.byType(ListView).first, const Offset(0, -620));
  await tester.pumpAndSettle();
  await expectLater(find.byType(MaterialApp), matchesGoldenFile('shots/$name.png'));
}

void main() {
  // Every drawing in the app holds its settled pose in tests: a repeating
  // animation and pumpAndSettle cannot both be right.
  setUp(() => artMotionPausedForTests = true);
  // Pinned to the day the goldens were recorded: home prints the due
  // date and the days to it, so an unpinned clock goes red tomorrow.
  setUp(() => appNow = () => DateTime(2026, 12, 29));
  tearDown(() => appNow = DateTime.now);

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  testWidgets('onboarding, the three panels', (tester) async {
    final state = await _state(locale: 'en', onboarded: false, weeksPregnantNow: 0);
    await _shoot(tester, _app(state, OnboardingPage(state: state)), 'onb_1');
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('shots/onb_2.png'));
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('shots/onb_3.png'));
  });

  testWidgets('the intro in Arabic', (tester) async {
    final state = await _state(locale: 'ar', onboarded: false, weeksPregnantNow: 0);
    await _shoot(tester, _app(state, OnboardingPage(state: state)), 'onb_ar_1');
  });

  testWidgets('home, English and Arabic', (tester) async {
    final en = await _state(locale: 'en');
    await _shoot(tester, _app(en, HomePage(state: en)), 'home_en');
    final ar = await _state(locale: 'ar');
    await _shoot(tester, _app(ar, HomePage(state: ar)), 'home_ar');
  });

  // The home at 200% text, because a button that fits at 100% is not a button
  // that fits, and the pair under the week card is the one a mother taps in the
  // first hour after a birth. This frame is the proof, not the reasoning.
  testWidgets('the home at a large text scale, English and Arabic', (tester) async {
    for (final entry in const [('en', 'home_en_large'), ('ar', 'home_ar_large')]) {
      final state = await _state(locale: entry.$1);
      await _shoot(tester, _app(state, HomePage(state: state), textScale: 2.0), entry.$2);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  // The part of a home screen a person judges last is the list under the fold:
  // this is where nineteen separate cards became one, and a capture of the top
  // of the screen cannot show it. A fresh pump per language, because a scroll
  // offset survives the next pumpWidget and would leak into the frame above.
  testWidgets('the home below the fold, English and Arabic', (tester) async {
    for (final entry in const [('en', 'home_en_lower'), ('ar', 'home_ar_lower')]) {
      final state = await _state(locale: entry.$1);
      await tester.pumpWidget(_app(state, HomePage(state: state)));
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pump(const Duration(milliseconds: 200));
      await _shootLower(tester, entry.$2);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('the week page, all six fields', (tester) async {
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
    );
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale);
      await _shoot(
        tester,
        _app(state, WeekPage(state: state, index: index)),
        locale == 'en' ? 'week_21' : 'week_21_ar',
      );
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('the week page, scrolled to the size block', (tester) async {
    // The one place the size drawing lives, in both directions: it is the
    // picture a person compares against what is on the kitchen table, so it is
    // shot on its own rather than trusted to sit correctly below the fold.
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale);
      final index = spec.weeks.indexWhere(
        (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
      );
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(state, WeekPage(state: state, index: index)),
      );
      await tester.runAsync(() async {
        final context = tester.element(find.byType(MaterialApp));
        for (final asset in const [
          'assets/size/carrot.webp',
          'assets/size/lemon.webp',
          'assets/size/avocado.webp',
        ]) {
          await precacheImage(AssetImage(asset), context);
        }
      });
      await tester.pump(const Duration(milliseconds: 400));
      await tester.drag(find.byType(ListView).first, const Offset(0, -660));
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('shots/week_size_$locale.png'));
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('the week page, the entry to the full week', (tester) async {
    // The door to the week cards, at the foot of the week page: the week at a
    // glance stays the surface, and the depth is one tap below it.
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
    );
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale);
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(state, WeekPage(state: state, index: index)),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.drag(find.byType(ListView).first, const Offset(0, -1400));
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('shots/week_entry_$locale.png'));
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('the week in full, the cards', (tester) async {
    // The first written week, at the size it is read: the card is one
    // idea with its own source line, and the flags keep the alert tint so the
    // part that must be found in a hurry is found by colour.
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
    );
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale);
      await _shoot(
        tester,
        _app(state, WeekCardsPage(state: state, index: index)),
        'week_cards_$locale',
      );
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('the week in full, the cards themselves', (tester) async {
    // Past the contents page, where the cards are read: this is the shot the
    // owner judges the Arabic on, because a contents page cannot show whether
    // a card reads like a person explaining something.
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
    );
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale);
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(state, WeekCardsPage(state: state, index: index)),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.drag(find.byType(ListView).first, const Offset(0, -1500));
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('shots/week_cards_body_$locale.png'));
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('the week in full, scrolled to the flags', (tester) async {
    // The flags are the last group on the page and the only one that changes
    // its colour, so it is shot rather than assumed.
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
    );
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale);
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(state, WeekCardsPage(state: state, index: index)),
      );
      await tester.pump(const Duration(milliseconds: 400));
      // The index sits above the cards, so the foot of a week is further down
      // than it used to be: drag until the end rather than guess a distance.
      for (var i = 0; i < 4; i++) {
        await tester.drag(find.byType(ListView).first, const Offset(0, -8000));
        await tester.pumpAndSettle();
      }
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('shots/week_cards_flags_$locale.png'));
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('week 22 at the rich shape', (tester) async {
    // The week the 73-card shape was approved on: the contents page closed,
    // the contents page with one group open, the cards themselves, and the
    // standing group at the foot.
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 22,
    );
    for (final locale in ['en', 'ar']) {
      Future<void> shoot(
        String name,
        Future<void> Function(WidgetTester) act,
      ) async {
        final state = await _state(locale: locale, weeksPregnantNow: 22);
        tester.view.physicalSize = const Size(390 * 2, 844 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          _app(state, WeekCardsPage(state: state, index: index)),
        );
        await tester.pump(const Duration(milliseconds: 400));
        await act(tester);
        await tester.pumpAndSettle();
        await expectLater(find.byType(MaterialApp),
            matchesGoldenFile('shots/week22_$name$locale.png'));
        await tester.pumpWidget(const SizedBox.shrink());
      }

      await shoot('index_', (t) async {});
      await shoot('open_', (t) async {
        final chip =
              find.textContaining(locale == 'en' ? 'Your body' : 'جسمك').first;
          await t.ensureVisible(chip);
          await t.pumpAndSettle();
          await t.tap(chip);
      });
      await shoot('body_', (t) async {
        await t.drag(find.byType(ListView).first, const Offset(0, -1400));
      });
      await shoot('standing_', (t) async {
        // To the standing group's own heading rather than to the end of the
        // page: the point of the shot is that the group announces itself.
        await t.scrollUntilVisible(
          find.text(locale == 'en' ? 'Ask about antenatal classes' : 'اسألي عن دروس الحمل'),
          600,
          maxScrolls: 400,
          scrollable: find.descendant(of: find.byType(ListView).first, matching: find.byType(Scrollable)).first,
        );
        await t.drag(find.byType(ListView).first, const Offset(0, 160));
      });
    }
  });

  testWidgets('week 23 at the same shape', (tester) async {
    // Week 23 at the same shape as week 22: the contents page closed, one group
    // open, the cards themselves, and the standing group at the foot.
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 23,
    );
    for (final locale in ['en', 'ar']) {
      Future<void> shoot(
        String name,
        Future<void> Function(WidgetTester) act,
      ) async {
        final state = await _state(locale: locale, weeksPregnantNow: 23);
        tester.view.physicalSize = const Size(390 * 2, 844 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          _app(state, WeekCardsPage(state: state, index: index)),
        );
        await tester.pump(const Duration(milliseconds: 400));
        await act(tester);
        await tester.pumpAndSettle();
        await expectLater(find.byType(MaterialApp),
            matchesGoldenFile('shots/week23_$name$locale.png'));
        await tester.pumpWidget(const SizedBox.shrink());
      }

      await shoot('index_', (t) async {});
      await shoot('open_', (t) async {
        final chip =
              find.textContaining(locale == 'en' ? 'Your body' : 'جسمك').first;
          await t.ensureVisible(chip);
          await t.pumpAndSettle();
          await t.tap(chip);
      });
      await shoot('body_', (t) async {
        await t.drag(find.byType(ListView).first, const Offset(0, -1400));
      });
      await shoot('standing_', (t) async {
        // To the standing group's own heading rather than to the end of the
        // page: the point of the shot is that the group announces itself.
        await t.scrollUntilVisible(
          find.text(locale == 'en' ? 'Ask about antenatal classes' : 'اسألي عن دروس الحمل'),
          600,
          maxScrolls: 400,
          scrollable: find.descendant(of: find.byType(ListView).first, matching: find.byType(Scrollable)).first,
        );
        await t.drag(find.byType(ListView).first, const Offset(0, 160));
      });
    }
  });

  testWidgets('the two weeks before conception', (tester) async {
    // Weeks 1 and 2 have no baby group and a shorter page than the later
    // weeks. They are shot for the same reason: the shape has to hold when the
    // content is thin, and a short week has to look deliberate rather than
    // unfinished.
    for (final weekNumber in [1, 2]) {
      final index = spec.weeks.indexWhere(
        (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == weekNumber,
      );
      final tag = weekNumber.toString().padLeft(2, '0');
      for (final locale in ['en', 'ar']) {
        Future<void> shoot(
          String name,
          Future<void> Function(WidgetTester) act,
        ) async {
          final state = await _state(locale: locale, weeksPregnantNow: weekNumber);
          tester.view.physicalSize = const Size(390 * 2, 844 * 2);
          tester.view.devicePixelRatio = 2.0;
          addTearDown(tester.view.reset);
          await tester.pumpWidget(
            _app(state, WeekCardsPage(state: state, index: index)),
          );
          await tester.pump(const Duration(milliseconds: 400));
          await act(tester);
          await tester.pumpAndSettle();
          await expectLater(find.byType(MaterialApp),
              matchesGoldenFile('shots/week${tag}_$name$locale.png'));
          await tester.pumpWidget(const SizedBox.shrink());
        }

        await shoot('index_', (t) async {});
        await shoot('open_', (t) async {
          final chip =
              find.textContaining(locale == 'en' ? 'Your body' : 'جسمك').first;
          await t.ensureVisible(chip);
          await t.pumpAndSettle();
          await t.tap(chip);
        });
      }
    }
  });

  testWidgets('the week cards have a front door', (tester) async {
    // The cards used to be reachable only from inside a week. This page is the
    // index of what has been written, and it opens any week rather than hers.
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale, weeksPregnantNow: 6);
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_app(state, AllWeeksPage(state: state)));
      await tester.pump(const Duration(milliseconds: 400));
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('shots/all_weeks_$locale.png'));
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('the whole list of written weeks, in one frame', (tester) async {
    // The phone frame above holds about ten rows, so a week added at the bottom
    // of the list leaves that picture byte-identical. That is how a stale shot
    // went out once: the file was re-shot at the head and the pixels had not
    // moved. This frame is tall enough for every row, so the picture changes
    // when the list does, and the count on each row is readable in it.
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale, weeksPregnantNow: 6);
      tester.view.physicalSize = const Size(390 * 2, 3000 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_app(state, AllWeeksPage(state: state)));
      await tester.pump(const Duration(milliseconds: 400));
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('shots/all_weeks_full_$locale.png'));
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('week 5 points at week 4 rather than repeating it', (tester) async {
    // The card that replaces twelve repeats. It has to look like a way in, so
    // it is shot as a reader would meet it.
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 5,
    );
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale, weeksPregnantNow: 5);
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(state, WeekCardsPage(state: state, index: index)),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.scrollUntilVisible(
        find.text(locale == 'en'
            ? 'These symptoms carry on for a few weeks'
            : 'هذه الأعراض تستمر أسابيع قليلة'),
        500,
        maxScrolls: 200,
        scrollable: find.descendant(of: find.byType(ListView).first, matching: find.byType(Scrollable)).first,
      );
      await tester.drag(find.byType(ListView).first, const Offset(0, 140));
      await tester.pumpAndSettle();
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('shots/week05_pointer_$locale.png'));
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('All weeks lists every week that has cards', (tester) async {
    // The front door is the one place a written week can go missing without
    // anything else failing: the week page still works, the tests still pass,
    // and the week is simply not listed. So the list is checked against spec.
    final written = <int>[
      for (final w in spec.weeks)
        if (w.cards.isNotEmpty) w.weekNumber,
    ];
    final state = await _state(locale: 'en', weeksPregnantNow: 6);
    tester.view.physicalSize = const Size(390 * 2, 844 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(state, AllWeeksPage(state: state)));
    await tester.pump(const Duration(milliseconds: 400));
    for (final number in written) {
      expect(find.text('Week $number'), findsOneWidget,
          reason: 'week $number has cards but All weeks does not list it');
    }
  });

  testWidgets('the week page in three palettes', (tester) async {
    // The same screen three times, so only the colour differs. He judges
    // colour by looking, not by reading a description of it.
    final state = await _state(locale: 'en');
    final index = spec.weeks.indexWhere(
      (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
    );
    for (final entry in [
      ('rose', AppPalette.rose),
      ('aqua', AppPalette.aqua),
      ('plum', AppPalette.plum),
    ]) {
      await _shoot(
        tester,
        _app(state, WeekPage(state: state, index: index), palette: entry.$2),
        'week_${entry.$1}',
      );
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('an article page, English and Arabic', (tester) async {
    // The white reading surface, on the page the week cards fill.
    for (final locale in ['en', 'ar']) {
      final state = await _state(locale: locale);
      final section = spec.sections.firstWhere((s) => s.items.length >= 5);
      await _shoot(
        tester,
        _app(state, SectionPage(section: section, state: state)),
        'section_$locale',
      );
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('the red flags page, the one screen allowed to shout',
      (tester) async {
    // The palette moved; this page must not. It is the only place in the app
    // where colour is a warning, so it is shot on its own to be looked at.
    final state = await _state(locale: 'en');
    tester.view.physicalSize = const Size(390 * 2, 844 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(state, HomePage(state: state)));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.scrollUntilVisible(
        find.byIcon(Icons.health_and_safety_outlined), 300,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.health_and_safety_outlined));
    await tester.pumpAndSettle();
    await expectLater(find.byType(MaterialApp),
        matchesGoldenFile('shots/red_flags_en.png'));
  });

  testWidgets('the log, one question per screen', (tester) async {
    final state = await _state(locale: 'en');
    await _shoot(tester, _app(state, LogStepsPage(state: state)), 'log_step_1');
    // The movements question is a choice, which is the step shape that replaced
    // the most controls: three full-width rows instead of a dropdown.
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('shots/log_step_5.png'));
  });
}
