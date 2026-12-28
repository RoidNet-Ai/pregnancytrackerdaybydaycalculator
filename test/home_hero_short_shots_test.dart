// The home hero on the short phone, both languages at 100%: 320x568 is the
// screen the fold is measured against, and the hero is the element that gives
// up height on it. The frame is here so the drawing that comes out of the
// self-sizing rule can be looked at rather than only measured.
//
//   flutter test --update-goldens test/home_hero_short_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/home_hero.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/l10n/digits.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
    if (icons.existsSync()) {
      await (FontLoader('MaterialIcons')
            ..addFont(Future.value(ByteData.view(icons.readAsBytesSync().buffer))))
          .load();
    }
  }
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

String _titleOnly(String title) {
  final i = title.indexOf(':');
  if (i < 0) return title;
  final rest = title.substring(i + 1).trim();
  return rest.isEmpty ? title : rest;
}

HomeHeroCopy _copy(String lang, int weekIndex) {
  final ar = lang == 'ar';
  final week = spec.weeks[weekIndex];
  return HomeHeroCopy(
    // The week, with the date it is counted from - the same date the number is
    // computed from, so the label cannot drift from the value.
    weekLabel: (n, from) => ar
        ? 'محسوباً من ${readableDate(from, 'ar').replaceAll(' ', '\u00A0')}'
        : 'Counted from ${readableDate(from, 'en')}',
    // The drawing, said out loud, from the same two values it is drawn from.
    artLabel: (n, title) => ar
        ? 'الأسبوع ${lat(n)}. الجنين مرسوم بنسب هذا الأسبوع، داخل الرحم. هذا الأسبوع: $title'
        : 'Week $n. The baby drawn at the proportions recorded for this week, '
            'inside the womb. This week: $title',
    title: _titleOnly(week.title(lang)),
    sentence: week.development(lang),
    logToday: ar ? 'سجّل يومك' : 'Log today',
    // Not الركلات: the literal plural of an English UI word. What she counts is
    // حركة الجنين, and that is what the tile says.
    kicks: ar ? 'حركة الجنين' : 'Kicks',
    appointments: ar ? 'المواعيد' : 'Appointments',
    allTools: ar ? 'كل الأدوات' : 'All tools',
    callLine: ar ? 'متى تطلب المساعدة فوراً' : 'When to call',
  );
}

Widget _page(String lang, double scale, int weekIndex) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: lang),
      locale: Locale(lang),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
          children: [
            HomeHero(
              week: spec.weeks[weekIndex].weekNumber,
              startedOn: DateTime(2026, 6, 12),
              copy: _copy(lang, weekIndex),
              onOpenWeek: () {},
              onLog: () {},
              onKicks: () {},
              onAppointments: () {},
              onAllTools: () {},
              onCall: () {},
            ),
          ],
        ),
      ),
    );

void main() {
  setUpAll(_loadFonts);
  setUp(() => artMotionPausedForTests = true);
  setUpAll(() => goldenFileComparator = _RecordOnly());

  for (final lang in ['en', 'ar']) {
    testWidgets('hero on a 320x568 phone, $lang', (tester) async {
      tester.view.physicalSize = const Size(320 * 2, 568 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_page(lang, 1.0, 22));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('shots/art/home_hero_320_$lang.png'),
      );
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
