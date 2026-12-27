// Every card in weeks 13 to 28, built on its own and photographed.
//
// The week page only ever showed the top of itself, so 148 of the 204 cards in
// these weeks had never been seen by a person: not by the owner, not by me, not
// by any test. A card that overflows, that draws its source line into its body,
// or that clips its Arabic had nowhere to show up. This sweep builds each card
// in a surface of its own, writes the picture, and fails on anything Flutter
// reports while drawing it.
//
//   flutter test test/week_card_sweep_test.dart
//
// The PNGs land in test/shots/cards/ and are not goldens: they are the record
// of what the sweep saw, and the failure signal is the drawing error, not a
// pixel diff. A card that changes on purpose changes its picture; a card that
// breaks fails here.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/week/week_card_view.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';

const String _outDir = 'test/shots/cards';

bool _iconsLoaded = false;

Future<void> _loadFonts() async {
  final loader = FontLoader('Almarai');
  for (final f in [
    'assets/fonts/almarai/Almarai-Regular.ttf',
    'assets/fonts/almarai/Almarai-Bold.ttf',
  ]) {
    loader.addFont(Future.value(ByteData.view(File(f).readAsBytesSync().buffer)));
  }
  await loader.load();

  // The chevron lives in the SDK's icon font, not in the app, so a capture run
  // does not get it for free and every pointer card draws an empty square -
  // which reads as a checkbox, and a checkbox on a card whose job is to open a
  // page is a worse fault than no icon at all. Loaded from FLUTTER_ROOT.
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) return;
  final icons =
      File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (!icons.existsSync()) return;
  final iconLoader = FontLoader('MaterialIcons')
    ..addFont(Future.value(ByteData.view(icons.readAsBytesSync().buffer)));
  await iconLoader.load();
  _iconsLoaded = true;
}

void main() {
  // Every drawing in the app holds its settled pose in tests: a repeating
  // animation and pumpAndSettle cannot both be right.
  setUp(() => artMotionPausedForTests = true);

  setUpAll(_loadFonts);

  final weeks = spec.weeks
      .where((w) =>
          w.phase == WeekPhase.pregnancy &&
          w.weekNumber >= 13 &&
          w.weekNumber <= 28 &&
          w.cards.isNotEmpty)
      .toList();

  test('the icon font is loaded, so a chevron is a chevron', () async {
    // A frame drawn without the SDK's icon font shows an empty square wherever
    // the app draws a chevron, and an empty square on a card whose job is to
    // open a page reads as a checkbox. That happened, and the frame was
    // reported as a design fault before anyone noticed the harness was at
    // fault. A sweep whose icons can silently become squares is not evidence,
    // so it proves the font here or it fails.
    expect(_iconsLoaded, isTrue,
        reason: 'the sweep is drawing icons as empty squares');
  });

  testWidgets('an icon is drawn from the icon font, not from the text font', (
    tester,
  ) async {
    // Loading the family is one thing; the app asking for it is another, and
    // both have to hold or a chevron becomes a square. This asserts the second:
    // the icon's own glyph is painted with the MaterialIcons family.
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: Icon(Icons.chevron_right))),
    ));
    await tester.pumpAndSettle();
    final rich = tester.widgetList<RichText>(find.byType(RichText)).toList();
    final families = rich.map((w) => w.text.style?.fontFamily).toList();
    expect(families.contains('MaterialIcons'), isTrue,
        reason: 'the icon is not drawn from the icon font');
    expect(tester.getSize(find.byIcon(Icons.chevron_right)).width,
        greaterThan(0));
  });

  test('the sweep has the weeks it is supposed to cover', () {
    // A sweep that quietly covers nothing is worse than no sweep.
    expect(weeks.map((w) => w.weekNumber),
        containsAll(<int>[13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28]));
    expect(weeks.fold<int>(0, (n, w) => n + w.cards.length),
        greaterThan(150));
  });

  for (final week in weeks) {
    testWidgets('week ${week.weekNumber}: every card draws', (tester) async {
      tester.view.physicalSize = const Size(390 * 2, 1000 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      final dir = Directory(_outDir)..createSync(recursive: true);
      for (var i = 0; i < week.cards.length; i++) {
        final card = week.cards[i];
        for (final locale in ['en', 'ar']) {
          if (!card.visibleIn(locale)) continue;
          await tester.pumpWidget(MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: buildTheme(spec, lang: locale, palette: AppPalette.aqua),
            locale: Locale(locale),
            builder: (context, child) => Directionality(
              textDirection:
                  locale == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            ),
            home: Scaffold(
              backgroundColor: Colors.white,
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: WeekCardView(card: card, lang: locale),
              ),
            ),
          ));
          await tester.pump(const Duration(milliseconds: 30));
          await tester.runAsync(() async {
            final image = await captureImage(
              tester.element(find.byType(WeekCardView)),
            );
            final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
            File('${dir.path}/week${week.weekNumber}_${i + 1}_$locale.png')
                .writeAsBytesSync(bytes!.buffer.asUint8List());
            image.dispose();
          });
        }
      }
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
