// Renders the home card in the three states the merge turns on: four weeks
// before the due date, on the due date, and two weeks after a birth, in both
// languages. Run with:
//
//   flutter test test/phase_shots_test.dart --update-goldens
//
// The images land in test/shots/. They are a rendering aid, not a test of the
// design: the assertions here only check that the right phase is on screen.

import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/app.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/program/program_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('Almarai');
  for (final path in const [
    'assets/fonts/almarai/Almarai-Regular.ttf',
    'assets/fonts/almarai/Almarai-Bold.ttf',
  ]) {
    final bytes = File(path).readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();

  // The icon glyphs live in the engine's own Material font, which a widget
  // test does not load for you: without this every icon renders as an empty
  // box and the frames misrepresent the screens.
  final icons = FontLoader('MaterialIcons');
  final otf = File(
      '/tmp/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (otf.existsSync()) {
    final bytes = otf.readAsBytesSync();
    icons.addFont(Future.value(ByteData.view(bytes.buffer)));
    await icons.load();
  }
}

Future<AppState> _stateWith(Map<String, Object> flags, String locale) async {
  SharedPreferences.setMockInitialValues({
    'locale': locale,
    'onboarded': true,
    'example_cleared': true,
    'flags': jsonEncode(flags),
  });
  final state = AppState();
  await state.load();
  return state;
}

Future<void> _shoot(
  WidgetTester tester,
  Map<String, Object> flags,
  String locale,
  String name,
) async {
  final state = await _stateWith(flags, locale);
  await tester.binding.setSurfaceSize(const Size(360, 800));
  await tester.pumpWidget(AppRoot(state: state));
  await tester.pumpAndSettle();
  final golden = File('shots/$name.png');
  if (!golden.existsSync()) {
    markTestSkipped('no committed golden set at shots/ - run with --update-goldens to create it');
    return;
  }
  await expectLater(find.byType(AppRoot), matchesGoldenFile(golden.path));
}

/// The goldens are a rendering aid, not a contract: font rasterisation differs
/// between machines, so this suite is skipped unless someone asks for it with
/// `SHOTS=1 flutter test test/phase_shots_test.dart --update-goldens`.
final bool _shooting = Platform.environment['SHOTS'] == '1';

void main() {
  // Every drawing in the app holds its settled pose in tests: a repeating
  // animation and pumpAndSettle cannot both be right.
  setUp(() => artMotionPausedForTests = true);

  final today = DateTime.now();
  final day = DateTime(today.year, today.month, today.day);
  final dueInFourWeeks = day.add(const Duration(days: 28));
  final bornTwoWeeksAgo = day.subtract(const Duration(days: 14));

  setUpAll(() async {
    if (_shooting) await _loadFonts();
  });

  testWidgets('four weeks before the due date', skip: !_shooting, (tester) async {
    await _shoot(tester, {'due_date': dueInFourWeeks.toIso8601String()}, 'en',
        'pregnancy_4w_before_en');
    expect(find.textContaining('week 36'), findsOneWidget);
    await _shoot(tester, {'due_date': dueInFourWeeks.toIso8601String()}, 'ar',
        'pregnancy_4w_before_ar');
  });

  testWidgets('week 18, a week that had no content before', skip: !_shooting,
      (tester) async {
    // 154 days to go is 18 weeks pregnant: the week added in this pass.
    final due = day.add(const Duration(days: 154));
    await _shoot(tester, {'due_date': due.toIso8601String()}, 'en', 'week18_en');
    expect(find.textContaining('week 18'), findsOneWidget);
    await _shoot(tester, {'due_date': due.toIso8601String()}, 'ar', 'week18_ar');
  });

  testWidgets('on the due date', skip: !_shooting, (tester) async {
    await _shoot(tester, {'due_date': day.toIso8601String()}, 'en',
        'pregnancy_due_today_en');
    expect(find.textContaining('week 40'), findsWidgets);
    await _shoot(tester, {'due_date': day.toIso8601String()}, 'ar',
        'pregnancy_due_today_ar');
  });

  testWidgets('the plan list shows both halves and marks this week',
      skip: !_shooting, (tester) async {
    for (final locale in ['en', 'ar']) {
      final state = await _stateWith({
        'due_date': day.toIso8601String(),
        'birth_date': bornTwoWeeksAgo.toIso8601String(),
      }, locale);
      await tester.binding.setSurfaceSize(const Size(360, 800));
      await tester.pumpWidget(MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildTheme(spec),
        home: Directionality(
          textDirection:
              locale == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: ProgramPage(state: state),
        ),
      ));
      await tester.pumpAndSettle();
      final g2 = File('shots/program_recovery_$locale.png');
      if (!g2.existsSync()) {
        markTestSkipped('no committed golden set at shots/ - run with --update-goldens');
        return;
      }
      await expectLater(find.byType(ProgramPage), matchesGoldenFile(g2.path));
      // The second half of the list is below the fold. Drag until the label is
      // on screen rather than guessing an offset: the list grows whenever a
      // week is added, and a fixed drag then lands on the wrong card.
      Future<bool> dragUntil(Finder f, {int steps = 40}) async {
        for (var i = 0; i < steps; i++) {
          if (f.evaluate().isNotEmpty) return true;
          await tester.drag(find.byType(ListView), const Offset(0, -300));
          await tester.pumpAndSettle();
        }
        return f.evaluate().isNotEmpty;
      }

      if (locale == 'en') {
        await dragUntil(find.text('After the birth'));
        await expectLater(find.byType(ProgramPage),
            matchesGoldenFile('shots/program_phase_boundary_en.png'));
        await dragUntil(find.text('this week'));
        await expectLater(find.byType(ProgramPage),
            matchesGoldenFile('shots/program_this_week_en.png'));
      } else {
        // The Arabic label cannot be found by text here: the finder compares
        // bytes and the source string is not the one this file can type. Drag a
        // fixed distance into the recovery half and shoot what is there.
        for (var i = 0; i < 26; i++) {
          await tester.drag(find.byType(ListView), const Offset(0, -300));
          await tester.pumpAndSettle();
        }
        await expectLater(find.byType(ProgramPage),
            matchesGoldenFile('shots/program_phase_boundary_ar.png'));
      }
    }
  });

  testWidgets('two weeks after the birth', skip: !_shooting, (tester) async {
    await _shoot(
        tester,
        {
          'due_date': day.toIso8601String(),
          'birth_date': bornTwoWeeksAgo.toIso8601String(),
        },
        'en',
        'recovery_2w_en');
    expect(find.textContaining('recovery week 3'), findsOneWidget);
    await _shoot(
        tester,
        {
          'due_date': day.toIso8601String(),
          'birth_date': bornTwoWeeksAgo.toIso8601String(),
        },
        'ar',
        'recovery_2w_ar');
  });
}
