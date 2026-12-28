// The three skeletons, in both directions. They are bars, so the Arabic frame
// is mostly a check that the bars start at the right edge.
//
//   flutter test --update-goldens test/skeleton_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/skeleton.dart';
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

Widget _page(String lang, SkeletonKind kind) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: lang),
      locale: Locale(lang),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: child ?? const SizedBox.shrink(),
      ),
      home: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
          children: [Skeleton(kind: kind)],
        ),
      ),
    );

void main() {
  setUpAll(_loadFonts);

  for (final lang in ['en', 'ar']) {
    for (final kind in SkeletonKind.values) {
      testWidgets('skeleton ${kind.name} $lang', (tester) async {
        tester.view.physicalSize = const Size(390 * 2, 700 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_page(lang, kind));
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull);
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('shots/art/skeleton_${kind.name}_$lang.png'),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }
}
