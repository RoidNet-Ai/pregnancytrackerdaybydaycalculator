// The size block, with the mark and without the picture.
//
// Three sizes in one frame, because the mark has to be right at all three
// shapes it covers: a root, a round fruit, and a seed. Both languages and both
// text scales, because the mark sits at the end of a sentence that changes
// length with the language.
//
//   flutter test --update-goldens test/size_bullet_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/size_bullet.dart';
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

const _sizes = [
  ('a carrot', 'جزرة', 'About the size of a carrot', 'بحجم جزرة تقريباً'),
  ('a lemon', 'ليمونة', 'About the size of a lemon', 'بحجم ليمونة تقريباً'),
  ('a lentil', 'عدسة', 'About the size of a lentil', 'بحجم عدسة تقريباً'),
];

Widget _block(String lang, double scale) {
  final ar = lang == 'ar';
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec, lang: lang),
    locale: Locale(lang),
    supportedLocales: const [Locale('en'), Locale('ar')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
      child: Directionality(
        textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
        child: child ?? const SizedBox.shrink(),
      ),
    ),
    home: Builder(
      builder: (context) {
        final theme = Theme.of(context);
        final scheme = theme.colorScheme;
        return Scaffold(
          backgroundColor: Colors.white,
          body: ListView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
            children: [
              for (final s in _sizes)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F0F1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: SizeBullet(sizeEn: s.$1, size: 14, color: scheme.onSurfaceVariant),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              ar ? s.$4 : s.$3,
                              style: theme.textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              ar ? 'رسم توضيحي، وليس قياساً.' : 'An illustration, not a measurement.',
                              style: theme.textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    ),
  );
}

void main() {
  setUpAll(_loadFonts);
  setUpAll(() => goldenFileComparator = _RecordOnly());

  testWidgets('the mark at the size of a bullet, three shapes, both languages',
      (tester) async {
    for (final lang in ['en', 'ar']) {
      for (final scale in [1.0, 2.0]) {
        tester.view.physicalSize = const Size(390 * 2, 500 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_block(lang, scale));
        await tester.pump(const Duration(milliseconds: 200));
        expect(tester.takeException(), isNull);
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile(
            'shots/art/size_bullet_${lang}_${scale == 1.0 ? '100' : '200'}.png',
          ),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      }
    }
  });
}
