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
  final root = Platform.environment['FLUTTER_ROOT'];
  final otf = root == null
      ? null
      : File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (otf == null || !otf.existsSync()) {
    // Loud, not silent: without this font every icon draws as an empty box, so
    // a frame rendered here would misrepresent the screen while the test
    // passed. The path comes from the SDK that is running the test, never from
    // one machine's /tmp.
    throw StateError('MaterialIcons font not found under FLUTTER_ROOT: $root');
  }
  final bytes = otf.readAsBytesSync();
  icons.addFont(Future.value(ByteData.view(bytes.buffer)));
  await icons.load();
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
  await expectLater(find.byType(AppRoot), matchesGoldenFile('shots/$name.png'));
}

/// The goldens are a rendering aid, not a contract: font rasterisation differs
/// between machines, so this suite is skipped unless someone asks for it with
/// `SHOTS=1 flutter test test/phase_shots_test.dart --update-goldens`.
final bool _shooting = Platform.environment['SHOTS'] == '1';

void main() {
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
      await expectLater(find.byType(ProgramPage),
          matchesGoldenFile('shots/program_recovery_$locale.png'));
      // The second half of the list is below the fold. Fixed drags rather than
      // a text finder: a finder is a fragile way to move a list.
      await tester.drag(find.byType(ListView), const Offset(0, -4600));
      await tester.pumpAndSettle();
      await expectLater(find.byType(ProgramPage),
          matchesGoldenFile('shots/program_phase_boundary_$locale.png'));
      await tester.drag(find.byType(ListView), const Offset(0, -700));
      await tester.pumpAndSettle();
      await expectLater(find.byType(ProgramPage),
          matchesGoldenFile('shots/program_this_week_$locale.png'));
      if (locale == 'en') {
        expect(find.text('this week'), findsOneWidget);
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
