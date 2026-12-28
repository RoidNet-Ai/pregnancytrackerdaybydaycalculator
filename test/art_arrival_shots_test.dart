// The arrival, caught in flight and settled, on a mock week page.
//
//   flutter test --update-goldens test/art_arrival_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/arrival.dart';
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



Widget _page(String lang) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: lang),
      locale: Locale(lang),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: child ?? const SizedBox.shrink(),
      ),
      home: Builder(
        builder: (context) {
          final theme = Theme.of(context);
          final scheme = theme.colorScheme;
          Widget block(String heading, String body, Color accent, int i) => ArtArrival(
                delay: Duration(milliseconds: 90 * i),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(heading, style: theme.textTheme.titleMedium?.copyWith(color: accent)),
                      const SizedBox(height: 4),
                      Text(body, style: theme.textTheme.bodyLarge),
                    ],
                  ),
                ),
              );
          return Scaffold(
            backgroundColor: Colors.white,
            body: ListView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
              children: [
                block('Your baby', 'Her eyelids are still fused, and the hands are opening and closing.', scheme.primary, 0),
                block('How you may feel', 'Tired in the afternoon, and hungry in a way that arrives suddenly.', scheme.secondary, 1),
                block('Your body', 'The top of the uterus is a little above the pubic bone now.', scheme.tertiary, 2),
              ],
            ),
          );
        },
      ),
    );

void main() {
  setUpAll(_loadFonts);

  testWidgets('caught in flight, then settled', (tester) async {
    tester.view.physicalSize = const Size(390 * 2, 700 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_page('en'));
    // The stagger is pumped, not jumped: one 320 ms pump lays out the frame
    // with the delayed blocks still at zero, which proves the fade and not the
    // rhythm. A step per delay lets each block start when it really would.
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 40));
    }
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('shots/art/arrival_en_320ms.png'),
    );
    await tester.pump(const Duration(milliseconds: 900));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('shots/art/arrival_en_settled.png'),
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
