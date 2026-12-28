// The 42-week line, in both languages, with and without a known week.
//
//   flutter test --update-goldens test/weeks_ruler_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/weeks_ruler.dart';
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
}
