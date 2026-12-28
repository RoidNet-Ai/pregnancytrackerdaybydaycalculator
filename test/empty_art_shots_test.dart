// The six empty-state marks, in both languages at 100% and 200%.
//
//   flutter test --update-goldens test/empty_art_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/empty_note.dart';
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

const _items = [
  // Each hint says what to do next, not how the screen feels. The first pass
  // had "Start one when she is busy", which reads smoothly and tells her
  // nothing: busy with what, and who is she.
  (EmptySubject.entries, 'No entries yet', 'لا توجد تدوينات بعد',
      'One line about today is enough. It stays on this phone.',
      'سطر واحد عن يومك يكفي. يبقى على هذا الهاتف.'),
  (EmptySubject.search, 'Nothing found', 'لا شيء مطابق',
      'Try a shorter word.', 'جرّبي كلمة أقصر.'),
  (EmptySubject.kicks, 'No sessions yet', 'لا جلسات بعد',
      'Count after a meal, when the baby is usually active.',
      'عُدّي بعد وجبة، حين تكون حركة الجنين عادةً أوضح.'),
  (EmptySubject.appointments, 'No appointments booked', 'لا مواعيد محجوزة',
      'Add the date from your notes and it will count down here.',
      'أضيفي التاريخ من ملاحظاتك وسيُحسب العدّ هنا.'),
  (EmptySubject.chart, 'Nothing recorded', 'لا يوجد سجل',
      'Add your weight twice and the first line appears.',
      'أضيفي وزنك مرتين فيظهر أول خط.'),
];

Widget _page(String lang, double scale) {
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
    home: Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        children: [
          for (final item in _items)
            EmptyArt(
              subject: item.$1,
              text: ar ? item.$3 : item.$2,
              hint: ar ? item.$5 : item.$4,
            ),
        ],
      ),
    ),
  );
}

void main() {
  setUpAll(_loadFonts);

  for (final lang in ['en', 'ar']) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('empty marks $lang at ${scale}x', (tester) async {
        tester.view.devicePixelRatio = 2.0;
        // Tall enough to lay all five blocks out, then cut to what they measure:
        // a frame that stops early would show four drawings and claim five.
        tester.view.physicalSize = const Size(390 * 2, 4000 * 2);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_page(lang, scale));
        await tester.pump(const Duration(milliseconds: 200));
        expect(tester.takeException(), isNull);
        final inkBottom = tester.getRect(find.byType(EmptyArt).last).bottom;
        tester.view.physicalSize = Size(390 * 2, (inkBottom + 8).ceilToDouble() * 2);
        await tester.pump();
        final scrollable = tester.state<ScrollableState>(find.byType(Scrollable).first);
        expect(scrollable.position.maxScrollExtent, 0,
            reason: 'the frame must hold all five blocks');
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile(
            'shots/art/empty_${lang}_${scale == 1.0 ? '100' : '200'}.png',
          ),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }
}
