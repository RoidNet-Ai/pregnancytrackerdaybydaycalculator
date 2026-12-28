// The due date is asked once, in onboarding. Home never asks again:
// with no date it shows a gentle prompt in the hero, and with a date it
// goes straight to the week, countdown and due-date chip.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/home_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';

Future<AppState> _state({DateTime? dueDate}) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': 'en',
    'flags': '{}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
  if (dueDate != null) await state.setDateFlag(kDueDateKey, dueDate);
  return state;
}

void main() {
  testWidgets('with no date home prompts gently, it does not interrogate',
      (tester) async {
    final state = await _state();
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(spec),
      home: HomePage(state: state),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.textContaining('Pick the date your doctor gave you'),
        findsOneWidget);
    expect(find.textContaining('days to your due date'), findsNothing);
  });

  testWidgets('a second launch goes straight to the week', (tester) async {
    final due = DateTime.now().add(const Duration(days: 140));
    final state = await _state(dueDate: due);
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(spec),
      home: HomePage(state: state),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.textContaining('Pick the date your doctor gave you'),
        findsNothing);
    expect(find.textContaining('Week '), findsWidgets);
    expect(find.textContaining('days to your due date'), findsOneWidget);
    expect(find.textContaining('Due date:'), findsOneWidget);
  });
}
