import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/appointment_dates.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/calculators_index.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/contraction_timer.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/due_date_calculator.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/gestation_reference.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/weight_gain_calculator.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A page on a phone, in one language, with the app's own theme around it.
Widget host(AppState state, Widget page) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec, lang: state.lang),
    locale: state.locale,
    supportedLocales: const [Locale('en'), Locale('ar')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    builder: (context, child) => Directionality(
      textDirection:
          state.lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: child ?? const SizedBox.shrink(),
    ),
    home: page,
  );
}

Future<AppState> stateWith(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  final state = AppState();
  await state.load();
  return state;
}

void main() {
  // The calculator screens carry drawings that move. A repeating animation and
  // pumpAndSettle cannot both be right, so the harness holds the settled pose.
  setUp(() => artMotionPausedForTests = true);

  const phone = Size(390, 844);

  Future<void> pumpPage(
    WidgetTester tester,
    AppState state,
    Widget page,
  ) async {
    tester.view.physicalSize = phone * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(host(state, page));
    await tester.pump();
  }

  for (final lang in ['en', 'ar']) {
    testWidgets('the due date screen reads in $lang with a date set',
        (tester) async {
      final state = await stateWith({
        'locale': lang,
        'flags': jsonEncode({'due_date': '2026-10-08T00:00:00.000'}),
      });
      await pumpPage(tester, state, DueDateCalculatorPage(state: state));

      expect(tester.takeException(), isNull);
      expect(find.text(lang == 'ar' ? 'موعد ولادتك' : 'Your due date'),
          findsOneWidget);
      // The three outputs the calculator owes: the date, the week and day, and
      // the trimester.
      expect(
        find.text(lang == 'ar' ? 'الثلث الثالث' : 'Third trimester'),
        findsOneWidget,
      );
      expect(find.textContaining('8 ${lang == 'ar' ? 'أكتوبر' : 'October'} 2026'),
          findsOneWidget);
    });

    testWidgets('the week and day screen reads in $lang', (tester) async {
      final state = await stateWith({
        'locale': lang,
        'flags': jsonEncode({'due_date': '2026-10-08T00:00:00.000'}),
      });
      await pumpPage(tester, state, GestationReferencePage(state: state));

      expect(tester.takeException(), isNull);
      expect(find.text(lang == 'ar' ? 'أثلاث الحمل' : 'The three trimesters'),
          findsOneWidget);
      expect(find.text(lang == 'ar' ? 'أنت هنا' : 'you are here'), findsOneWidget);
    });

    testWidgets('the weight screen reads in $lang and shows the range',
        (tester) async {
      // A due date 200 days out puts the pregnancy in the first trimester, so
      // one kilogram of gain is inside the range rather than past it.
      final due = DateTime.now().add(const Duration(days: 200));
      final state = await stateWith({
        'locale': lang,
        'flags': jsonEncode({
          'due_date':
              DateTime(due.year, due.month, due.day).toIso8601String(),
        }),
      });
      await pumpPage(tester, state, WeightGainCalculatorPage(state: state));

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), '60');
      await tester.enterText(fields.at(1), '165');
      await tester.enterText(fields.at(2), '61');
      await tester.pump();

      expect(tester.takeException(), isNull);
      // The drawing sits above the inputs now, so the answer and the verdict
      // both start below the fold: a ListView builds only what is on the
      // screen, and the list has to be scrolled to them.
      final verdict =
          find.text(lang == 'ar' ? 'داخل المدى.' : 'Inside the range.');
      await tester.scrollUntilVisible(verdict, 200,
          scrollable: find.byType(Scrollable).first);
      expect(
        find.text(lang == 'ar' ? 'من 11.5 إلى 16 كغم' : '11.5 to 16 kg'),
        findsOneWidget,
      );
      expect(verdict, findsOneWidget);
    });

    testWidgets('the contraction screen reads in $lang and logs one',
        (tester) async {
      final state = await stateWith({'locale': lang});
      await pumpPage(tester, state, ContractionTimerPage(state: state));

      expect(tester.takeException(), isNull);
      await tester.tap(find.text(lang == 'ar' ? 'ابدئي انقباضة' : 'Start a contraction'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await tester.tap(find.text(lang == 'ar' ? 'توقفت' : 'It has stopped'));
      await tester.pump();

      expect(tester.takeException(), isNull);
      // The contraction is on the list: the first one has no gap before it, and
      // the empty note is gone. The arithmetic is covered by the unit tests,
      // which do not depend on the test clock.
      expect(find.text(lang == 'ar' ? 'الأولى' : 'The first one'), findsOneWidget);
      expect(
        find.text(lang == 'ar'
            ? 'لا شيء مقيس في الساعة الأخيرة.'
            : 'Nothing timed in the last hour.'),
        findsNothing,
      );
    });

    testWidgets('the appointments screen reads in $lang', (tester) async {
      final state = await stateWith({
        'locale': lang,
        'flags': jsonEncode({'due_date': '2026-10-08T00:00:00.000'}),
      });
      await pumpPage(tester, state, AppointmentDatesPage(state: state));

      expect(tester.takeException(), isNull);
      expect(
        find.textContaining('12 ${lang == 'ar' ? 'مارس' : 'March'} 2026'),
        findsOneWidget,
      );
    });

    testWidgets('the index lists all five in $lang', (tester) async {
      final state = await stateWith({'locale': lang});
      await pumpPage(tester, state, CalculatorsIndexPage(state: state));

      expect(tester.takeException(), isNull);
      expect(find.byType(ListTile), findsNWidgets(5));
    });
  }

  testWidgets('on the last day the card says so, and the day after it does not',
      (tester) async {
    // The whooping cough window runs 16 to 32 weeks, and its last day is 50
    // days before the due date: week 32 opens 56 days out and runs six more. Both due dates here are set from today so the
    // test means the same thing whenever it runs; the assertion is about the
    // sentence, not the date.
    String dueFrom(Duration away) {
      final d = DateTime.now().add(away);
      return DateTime(d.year, d.month, d.day).toIso8601String();
    }

    final lastDay = await stateWith({
      'locale': 'en',
      'flags': jsonEncode({'due_date': dueFrom(const Duration(days: 50))}),
    });
    await pumpPage(tester, lastDay, AppointmentDatesPage(state: lastDay));
    expect(tester.takeException(), isNull);
    expect(find.text('Due now'), findsOneWidget);
    expect(
        find.text(
            'Today is the last day for this one. Ask about it today, not at the next visit.'),
        findsOneWidget,
        reason: 'on the last day the app knows the answer and should say it');

    final dayAfter = await stateWith({
      'locale': 'en',
      'flags': jsonEncode({'due_date': dueFrom(const Duration(days: 49))}),
    });
    await pumpPage(tester, dayAfter, AppointmentDatesPage(state: dayAfter));
    expect(find.text('Due now'), findsNothing);
    expect(find.text('Next'), findsOneWidget);
    expect(
        find.textContaining('Today is the last day'), findsNothing,
        reason: 'the sentence is for the last day only');
  });

  testWidgets('a screen with no due date says what is missing, and offers the '
      'calculator that sets it', (tester) async {
    final state = await stateWith({'locale': 'en'});
    await pumpPage(tester, state, GestationReferencePage(state: state));

    expect(find.text('This needs your due date'), findsOneWidget);
    await tester.tap(find.text('Open the due date calculator'));
    await tester.pumpAndSettle();
    expect(find.byType(DueDateCalculatorPage), findsOneWidget);
  });
}
