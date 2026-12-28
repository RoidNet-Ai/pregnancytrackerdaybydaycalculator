// The kick trail, drawn from recorded times: both languages, and the state
// where she has recorded one kick and there is no line to draw.
//
//   flutter test --update-goldens test/kick_trail_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/kick_trail.dart';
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

/// Three sessions in one day: five kicks early, two at midday, five in the
/// afternoon. The gaps between them are the shape the drawing is for.
List<DateTime> _day() {
  final base = DateTime(2026, 12, 28);
  int m(int minutes) => minutes;
  return [
    for (final x in [432, 436, 441, 447, 454]) base.add(Duration(minutes: m(x))),
    for (final x in [642, 650]) base.add(Duration(minutes: m(x))),
    for (final x in [800, 808, 813, 822, 830]) base.add(Duration(minutes: m(x))),
  ];
}

Widget _screen(String lang, List<DateTime> kicks) {
  final ar = lang == 'ar';
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec, lang: lang),
    home: Builder(
      builder: (context) {
        final theme = Theme.of(context);
        return Scaffold(
          backgroundColor: const Color(0xFFEDF3F2),
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(ar ? '١٨' : '18',
                    textAlign: ar ? TextAlign.right : TextAlign.left,
                    style: theme.textTheme.displaySmall
                        ?.copyWith(fontWeight: FontWeight.w700)),
                Text(ar ? 'حتى الآن' : 'so far',
                    textAlign: ar ? TextAlign.right : TextAlign.left,
                    style: theme.textTheme.bodySmall),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
                    child: SizedBox(
                      height: 72,
                      child: KickTrail(
                        kicks: kicks,
                        rtl: ar,
                        emptyLabel: ar ? 'رفسة واحدة مسجّلة' : 'one kick recorded',
                        semanticsLabel: ar ? 'مسار الحركات اليوم' : 'Kicks today',
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(ar ? 'اضغطي' : 'Tap',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge),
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
    for (final one in [false, true]) {
      testWidgets('kick trail $lang one=$one', (tester) async {
        tester.view.physicalSize = const Size(390 * 2, 844 * 2);
        tester.view.devicePixelRatio = 2.0;
        addTearDown(tester.view.reset);
        final kicks = one ? [_day().first] : _day();
        await tester.pumpWidget(_screen(lang, kicks));
        await tester.pump(const Duration(milliseconds: 900));
        expect(tester.takeException(), isNull);
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('shots/art/kick_${one ? 'one' : 'day'}_$lang.png'),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }

  test('the two end labels cannot meet at 390 wide', () {
    // The widest Arabic-Indic time is what will collide, not the English one,
    // so the measurement is made on the widest possible pair.
    double width(String s) {
      final p = TextPainter(
        text: TextSpan(
          text: s,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      return p.width;
    }

    const available = 320 - 28; // the design box, less the 14 at each end
    final pairs = [
      ['07:12', '13:40'],
      ['٠٧:١٢', '١٣:٤٠'],
      ['٢٣:٥٩', '٢٣:٥٩'],
    ];
    for (final pair in pairs) {
      final gap = available - width(pair[0]) - width(pair[1]);
      expect(gap, greaterThan(80), reason: '${pair[0]} / ${pair[1]} leave $gap');
    }
  });

  testWidgets('a tap adds a tick and starts nothing', (tester) async {
    tester.view.physicalSize = const Size(390 * 2, 844 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    final day = _day();
    await tester.pumpWidget(_screen('en', day));
    await tester.pumpAndSettle();
    await tester.pumpWidget(_screen('en', [...day, day.last.add(const Duration(minutes: 3))]));
    await tester.pump();
    // If the tap had started an animation, the frame queue would still be busy.
    expect(tester.binding.hasScheduledFrame, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
