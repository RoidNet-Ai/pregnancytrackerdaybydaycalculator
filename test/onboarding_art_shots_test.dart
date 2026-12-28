// The three onboarding panels, drawn in code, in both languages.
//
//   flutter test --update-goldens test/onboarding_art_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/onboarding_art.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/l10n/strings.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';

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

class _RecordOnly extends GoldenFileComparator {
  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final file = File('test/${golden.path}');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(imageBytes);
    return true;
  }

  @override
  Future<void> update(Uri golden, Uint8List imageBytes) => compare(imageBytes, golden);

  @override
  Uri getTestUri(Uri key, int? version) => key;
}

Widget _panel(String lang, OnboardingPanel panel) {
  final ar = lang == 'ar';
  final title = switch (panel) {
    OnboardingPanel.week => t('onb_week_title', lang),
    OnboardingPanel.schedule => t('onb_schedule_title', lang),
    OnboardingPanel.call => t('onb_call_title', lang),
  };
  final body = switch (panel) {
    OnboardingPanel.week => t('onb_week_body', lang),
    OnboardingPanel.schedule => t('onb_schedule_body', lang),
    OnboardingPanel.call => t('onb_call_body', lang),
  };
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec, lang: lang),
    locale: Locale(lang),
    supportedLocales: const [Locale('en'), Locale('ar')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    builder: (context, child) => Directionality(
      textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
      child: child ?? const SizedBox.shrink(),
    ),
    home: Builder(
      builder: (context) {
        final theme = Theme.of(context);
        return Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Column(
              children: [
                Expanded(child: Center(child: OnboardingArt(panel: panel, semanticsLabel: title))),
                const SizedBox(height: 16),
                Text(title, textAlign: TextAlign.center, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(body, textAlign: TextAlign.center, style: theme.textTheme.bodyLarge),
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
  setUpAll(() => goldenFileComparator = _RecordOnly());

  for (final lang in ['en', 'ar']) {
    for (final panel in OnboardingPanel.values) {
      testWidgets('onboarding ${panel.name} $lang', (tester) async {
        tester.view.physicalSize = const Size(390 * 2, 844 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_panel(lang, panel));
        await tester.pump(const Duration(milliseconds: 200));
        expect(tester.takeException(), isNull);
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('shots/art/onb_${panel.name}_$lang.png'),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }
}
