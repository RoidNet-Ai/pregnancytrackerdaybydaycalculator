import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/l10n/digits.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/widgets/record_table.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/log/log_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/report/report_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

/// The report is a table and the log writes its dates out.
///
/// The report used to be one block of text with every value joined to its date
/// by " | ", and the log printed the stored ISO date on every row. Both passed
/// every test in the suite, because nothing read the shape of what was drawn.
void main() {
  // Every drawing in the app holds its settled pose in tests: a repeating
  // animation and pumpAndSettle cannot both be right.
  setUp(() => artMotionPausedForTests = true);

  Future<AppState> seeded(String locale) async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'locale': locale,
      'flags': '{}',
      'steps': <String>[],
      'start': DateTime(2026, 8, 1).toIso8601String(),
      'entries':
          '[{"date":"2026-12-19T09:00:00.000","values":{"weight":71.4,"bp":118,"bp_dia":76,"symptoms":5,"movements":"usual","sleep":6,"mood":7},"note":"Saw the midwife, all fine"},'
              '{"date":"2026-12-12T09:00:00.000","values":{"weight":70.8,"bp":112,"bp_dia":70,"symptoms":7,"movements":"less","sleep":5,"mood":5},"note":""}]',
    });
    final state = AppState();
    await state.load();
    return state;
  }

  Future<List<String>> screenTexts(WidgetTester tester, Widget page, String lang) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en'), Locale('ar')],
      home: page,
    ));
    await tester.pump(const Duration(milliseconds: 200));
    return tester
        .widgetList<Text>(find.byType(Text))
        .map((text) => text.data ?? '')
        .toList();
  }

  // The pipe rule is about rows, not about the brand. The live Play listing's
  // Arabic name is "متابعة الحمل يوم بيوم | حملي", and it carries a pipe on
  // purpose - it is the name ten thousand people already have on their phone.
  // A page that printed it was failing a rule written for the old report, which
  // joined every value to its date with " | ". The rule is worth keeping, so it
  // is aimed at what it was aimed at: no text on the page may carry a pipe
  // except the app's own name.
  void expectNoPipeRows(List<String> texts, String lang) {
    final offenders = texts
        .where((text) => text.contains('|') && text != spec.name(lang))
        .toList();
    expect(offenders, isEmpty,
        reason: 'the report still joins a row with pipes: $offenders');
  }

  testWidgets('the English report is a table with written-out dates',
      (tester) async {
    final state = await seeded('en');
    final texts = await screenTexts(tester, ReportPage(state: state), 'en');
    final page = texts.join('\n');
    expect(page, contains('19 Dec'));
    expect(page, isNot(contains('2026-12-19')),
        reason: 'the report still prints a stored ISO date');
    expectNoPipeRows(texts, 'en');
    // A column per measure, one heading per card and not a label repeated on
    // every row. Sleep and Mood have the same short heading and long label, so
    // a heading that equals the long label is only wrong when it is not the
    // heading. The record is a card per week now, so the count that is right is
    // one per card: an unlabelled card is a column of numbers nobody can read.
    final cards = reportWeeks(state.entries).length;
    for (final field in recordColumns()) {
      final heading = recordHeading(field, 'en');
      expect(texts.where((text) => text == heading).length, cards,
          reason: 'the $heading heading is not drawn once per week card');
      if (heading != field.label('en')) {
        expect(texts.where((text) => text == field.label('en')), isEmpty,
            reason:
                'the report still repeats "${field.label('en')}" on every row');
      }
    }
    expect(page, contains('average'));
    expect(page, contains('71.4'));
    expect(page, contains('Saw the midwife, all fine'));
  });

  testWidgets('the Arabic report is a table with written-out dates',
      (tester) async {
    final state = await seeded('ar');
    final texts = await screenTexts(tester, ReportPage(state: state), 'ar');
    final page = texts.join('\n');
    expect(page, contains('19 ديسمبر'));
    expect(page, isNot(contains('2026-12-19')));
    // The Arabic name carries a pipe of its own, so the check is scoped to
    // everything that is not the name rather than dropped.
    expectNoPipeRows(texts, 'ar');
    expect(page, contains('المتوسط'));
  });

  testWidgets('the log writes its dates out and hides delete behind a menu',
      (tester) async {
    final state = await seeded('en');
    await screenTexts(tester, LogPage(state: state), 'en');
    // The log opens on the history: the newest entry is visible without
    // scrolling past a full-height blank form.
    expect(find.text('19 December 2026'), findsOneWidget);
    expect(find.text('Add entry'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Notes (optional)'), findsNothing,
        reason: 'the form is open before the button is tapped');

    // The entry is a page of its own now, one question per screen, so the
    // form is not on this screen and Save is not reachable until the last
    // step. What has to stay true: tapping the button starts the flow, the
    // first question is the first field, and leaving puts the history back.
    await tester.tap(find.text('Add entry'));
    await tester.pumpAndSettle();
    expect(find.text('Step 1 of 9'), findsOneWidget);
    expect(find.text('Weight (kg)'), findsOneWidget);
    expect(find.text('Save'), findsNothing,
        reason: 'Save is offered before the questions have been asked');
    // Eight questions, then the note, and Save is only on the last screen.
    for (var i = 0; i < 8; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Step 9 of 9'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);

    // The close button leaves the flow and puts the history back.
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Step 9 of 9'), findsNothing);
    expect(find.text('19 December 2026'), findsOneWidget);
    expect(find.textContaining('2026-12-19'), findsNothing,
        reason: 'the log still prints a stored ISO date');
    expect(find.byType(PopupMenuButton<String>), findsWidgets);
    expect(find.widgetWithText(TextButton, 'Delete'), findsNothing,
        reason: 'Delete is still a button on every row');

    // The menu deletes, and the snackbar puts it back.
    await tester.tap(find.byType(PopupMenuButton<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();
    expect(state.entries.length, 1);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(state.entries.length, 2);
  });

  testWidgets('the Arabic log names its heading once and the add icon leads',
      (tester) async {
    final state = await seeded('ar');
    await screenTexts(tester, LogPage(state: state), 'ar');
    final texts = tester
        .widgetList<Text>(find.byType(Text))
        .map((text) => text.data ?? '')
        .toList();
    // The page title and the section heading must not be the same word: one
    // screen, one word, two headings is the doubled label in another language.
    expect(texts.where((text) => text == 'السجل').length, 1);
    expect(texts, contains('التسجيلات'));

    // In Arabic the leading edge is the right, so the plus belongs to the
    // right of its label.
    final iconX = tester.getCenter(find.byIcon(Icons.add)).dx;
    final label = find.descendant(
      of: find.byType(FilledButton),
      matching: find.byType(Text),
    );
    expect(tester.getCenter(label.first).dx, lessThan(iconX));
  });

  testWidgets(
      'a blood pressure shows both numbers, and the systolic alone when half was saved',
      (tester) async {
    final state = await seeded('en');
    // One entry saved before the diastolic field existed.
    await state.addEntry(LogEntry(
      date: DateTime(2026, 12, 1, 9),
      values: const {'weight': 69.5, 'bp': 110, 'symptoms': 4},
    ));
    await screenTexts(tester, ReportPage(state: state), 'en');
    // Asserted on the rendered tree, not on a formatted string: the cell the
    // person reads is what is being tested.
    final table = find.byType(RecordTable);
    expect(table, findsOneWidget);
    expect(
        find.descendant(of: table, matching: find.text('118/76')), findsOneWidget,
        reason: 'a complete reading must show both numbers');
    expect(find.descendant(of: table, matching: find.text('110')), findsOneWidget,
        reason: 'an incomplete reading shows the systolic alone, no slash');
    expect(
        find.descendant(
            of: table,
            matching: find.textContaining('/', findRichText: true)),
        findsNWidgets(3),
        reason: 'only the two complete readings and their average carry a slash');
    // The average pairs up the two complete readings and carries the count it
    // is over: three rows, two pairs.
    expect(
        find.descendant(
            of: table, matching: find.textContaining('115/73 (2)')),
        findsOneWidget,
        reason: 'the average must name the number of pairs it is over');
    // And the page says the incomplete reading is incomplete.
    expect(find.textContaining('systolic only'), findsOneWidget,
        reason: 'an incomplete reading must be named, not drawn as punctuation');
    expect(find.textContaining('110/-'), findsNothing,
        reason: 'a dash is punctuation where a decision belongs');
  });

  testWidgets('an incomplete blood pressure reads the same in Arabic',
      (tester) async {
    // The app ships in both languages and the cell is built the same way in
    // both, but a dash is a character, and a character does not translate: the
    // Arabic build is where the same defect would survive a test written only
    // in English.
    final state = await seeded('ar');
    await state.addEntry(LogEntry(
      date: DateTime(2026, 12, 1, 9),
      values: const {'weight': 69.5, 'bp': 110, 'symptoms': 4},
    ));
    await screenTexts(tester, ReportPage(state: state), 'ar');
    final table = find.byType(RecordTable);
    expect(table, findsOneWidget);
    expect(find.descendant(of: table, matching: find.text('110')), findsOneWidget,
        reason: 'the systolic stands alone in Arabic too');
    expect(find.descendant(of: table, matching: find.textContaining('/-')),
        findsNothing,
        reason: 'a dash in the Arabic build is the same defect in another script');
    expect(find.textContaining('الانقباضي فقط'), findsOneWidget,
        reason: 'the note names the incomplete reading in Arabic');
  });

  testWidgets('with no paired reading the average says so, in both languages',
      (tester) async {
    // A systolic mean drawn where a blood pressure average belongs is the same
    // defect as a label naming the wrong denominator: the number is honest and
    // the cell is not.
    for (final lang in ['en', 'ar']) {
      SharedPreferences.setMockInitialValues({
        'onboarded': true,
        'locale': lang,
        'flags': '{}',
        'steps': <String>[],
        'start': DateTime(2026, 8, 1).toIso8601String(),
        'entries':
            '[{"date":"2026-12-19T09:00:00.000","values":{"weight":71.4,"bp":118},"note":""},'
                '{"date":"2026-12-12T09:00:00.000","values":{"weight":70.8,"bp":112},"note":""}]',
      });
      final state = AppState();
      await state.load();
      await screenTexts(tester, ReportPage(state: state), lang);
      final table = find.byType(RecordTable);
      expect(table, findsOneWidget);
      expect(
          find.descendant(
              of: table,
              matching: find.text(
                  lang == 'ar' ? 'لا قراءة مزدوجة' : 'No paired reading')),
          findsOneWidget,
          reason: 'the cell has to say there is no pair, not draw a mean');
      expect(find.descendant(of: table, matching: find.text('115')),
          findsNothing,
          reason: '115 is the mean of the two systolics, not a blood pressure');
      // The record is a card per week now, and 19 and 12 December fall in two
      // of them: each card names the half reading it holds, and neither card
      // speaks for rows it does not show.
      expect(find.textContaining(lang == 'ar' ? 'دون الانبساطي' : 'systolic only'),
          findsNWidgets(2),
          reason: 'the note still says why there is no pair, in the card it is in');
    }
  });

  testWidgets('a scale on the log shows what it is out of', (tester) async {
    final state = await seeded('en');
    final texts = await screenTexts(tester, LogPage(state: state), 'en');
    expect(texts, contains('5 / 10'),
        reason: 'a number with no scale on it teaches the reader nothing');
  });

  test('the percent rounds instead of flooring', () {
    // 19 of 101 is 18.8. The program floored it and printed 18%.
    expect(percentOf(19, 101), 19, reason: '18.8 rounds to 19');
    expect(percentOf(0, 101), 0, reason: 'nothing done reads 0%');
    expect(percentOf(101, 101), 100, reason: 'all done reads 100%');
    expect(percentOf(100, 101), 99, reason: 'never 100% before the last step');
    expect(percentOf(1, 1000), 1, reason: 'never 0% after the first step');
    expect(percentOf(3, 0), 0, reason: 'no steps is 0%, not a division');
  });

  testWidgets('the header names the span the table covers', (tester) async {
    final state = await seeded('en');
    await screenTexts(tester, ReportPage(state: state), 'en');
    // The entries are 19 and 12 December; the header says which days it holds
    // rather than "the last weeks", which names nothing.
    expect(find.text('2 entries · 12 Dec to 19 Dec'), findsOneWidget);
  });
}
