// The first screen asks once. A woman who set her date yesterday must not meet
// the question again today: the state keeps the date, so the same widget renders
// the week instead of the question. This is the test that says so, because a
// first screen that asks again on every launch would undo the whole redesign.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/home_page.dart';

Future<AppState> _state({String? programmeStart}) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': 'en',
    'flags': programmeStart == null
        ? '{}'
        : '{"programme_start": "${DateTime.parse(programmeStart).toIso8601String()}"}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
  return state;
}

void main() {
  testWidgets('with no date it asks, and only asks', (tester) async {
    final state = await _state();
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(spec),
      home: HomePage(state: state),
    ));
    await tester.pumpAndSettle();
    expect(find.textContaining('last period'), findsOneWidget);
    expect(find.text('I do not know that date'), findsOneWidget);
  });

  testWidgets('a second launch goes straight to the week', (tester) async {
    final state = await _state(programmeStart: '2026-08-03');
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(spec),
      home: HomePage(state: state),
    ));
    // The hero's halo breathes, so there is no settled frame to wait for: two
    // pumps is the first frame and one breath later.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    // The question is gone and the week is what is on the screen.
    expect(find.textContaining('last period'), findsNothing);
    // The date line no longer names the week as well: the numeral under it is
    // the week. What it still does is say what the count runs from.
    expect(find.textContaining('Counted from'), findsOneWidget);
  });
}
