// The 42-week line, in both languages, with and without a known week.
//
//   flutter test --update-goldens test/weeks_ruler_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/weeks_ruler.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/week/all_weeks_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/l10n/strings.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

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

List<int> get _weeks => [
      for (final w in spec.weeks)
        if (w.phase == WeekPhase.pregnancy) w.weekNumber,
    ];

Widget _screen(String lang, int? current) {
  final ar = lang == 'ar';
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec, lang: lang),
    home: Builder(
      builder: (context) {
        final theme = Theme.of(context);
        return Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // The app's own words, not the harness's: a frame that says
                // something the app does not say is not evidence.
                Text(t('all_weeks', lang),
                    textAlign: ar ? TextAlign.right : TextAlign.left,
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 20),
                WeeksRuler(
                  weeks: _weeks,
                  current: current,
                  rtl: ar,
                  // Spoken, not drawn: the page owns this sentence, so the
                  // harness supplies a stand-in that no frame can show.
                  semanticsLabel: ar ? 'أين أنت بين الأسابيع' : 'Where you are in the weeks',
                ),
                const SizedBox(height: 24),
                Text(t('all_weeks_note', lang),
                    textAlign: ar ? TextAlign.right : TextAlign.left,
                    style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        );
      },
    ),
  );
}


/// The page, not the widget, because the week the pin draws comes from the
/// screen's own arithmetic. The harness that drew the ruler directly could not
/// fail on a clamp at the call site: it handed the drawing the number it wanted
/// to see. This one hands the page a due date and lets the app count.
Future<AppState> _stateAtWeek(int weeks) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': 'en',
    'flags': '{}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
  // A due date that puts her in the week asked for, counted the way the app
  // counts: 280 days from the first day of the last period.
  await state.setDateFlag(kDueDateKey, DateTime.now().add(Duration(days: 280 - weeks * 7)));
  return state;
}

Widget _page(AppState state) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: 'en'),
      locale: const Locale('en'),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: AllWeeksPage(state: state),
    );

void main() {
  setUpAll(_loadFonts);

  for (final lang in ['en', 'ar']) {
    for (final current in [28, null]) {
      testWidgets('weeks ruler $lang current=$current', (tester) async {
        tester.view.physicalSize = const Size(390 * 2, 300 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_screen(lang, current));
        await tester.pump();
        expect(tester.takeException(), isNull);
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('shots/art/weeks_${lang}_${current ?? 'none'}.png'),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }

  test('the ruler holds every week the list holds', () {
    expect(_weeks.length, 42);
    expect(_weeks.first, 1);
    expect(_weeks.last, 42);
  });

  // Three weeks, because two is not enough: 6 and 21 both draw inside the
  // first twelve marks, so a clamp at 12 passes both. 30 is the one that
  // tells the truth, and the three frames must not be the same frame.
  for (final week in [6, 21, 30]) {
    testWidgets('the page puts the pin on week $week', (tester) async {
      tester.view.physicalSize = const Size(390 * 2, 900 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      final state = await _stateAtWeek(week);
      await tester.pumpWidget(_page(state));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(WeeksRuler),
        matchesGoldenFile('shots/art/ruler_pin_$week.png'),
      );
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  test('the three pins are three different frames', () {
    final six = File('test/shots/art/ruler_pin_6.png').readAsBytesSync();
    final twentyOne = File('test/shots/art/ruler_pin_21.png').readAsBytesSync();
    final thirty = File('test/shots/art/ruler_pin_30.png').readAsBytesSync();
    expect(six, isNot(equals(twentyOne)),
        reason: 'weeks 6 and 21 must not draw the same mark');
    expect(twentyOne, isNot(equals(thirty)),
        reason: 'a clamp that stops at the first phase makes 21 and 30 the same week');
  });
}
