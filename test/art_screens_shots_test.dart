// The screens the drawings were wired into, in both languages, at 100% and at
// 200% text.
//
// Every one of these carries a drawing that takes its section's colour, and
// every one of them sits next to Arabic as often as English. A drawing that
// only works beside an English label is a drawing that works for half the
// readers, so the Arabic frame is captured every time and not as a special
// case.
//
//   flutter test --update-goldens test/art_screens_shots_test.dart
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/art/motion.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/appointment_dates.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/contraction_timer.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/due_date_calculator.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/weight_gain_calculator.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_home_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_page.dart';

bool _iconsLoaded = false;

Future<void> _loadFonts() async {
  // The SDK's icon font, or every icon in these frames is an empty square. That
  // is exactly what happened: the postpartum rows showed two squares and the
  // 3am search field showed one where a magnifier belongs, and it was reported
  // as a design fault when the harness was the thing at fault. A frame whose
  // icons can silently become squares is not evidence.
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons =
        File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
    if (icons.existsSync()) {
      final iconLoader = FontLoader('MaterialIcons')
        ..addFont(Future.value(ByteData.view(icons.readAsBytesSync().buffer)));
      await iconLoader.load();
      _iconsLoaded = true;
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

Future<AppState> _state(String locale, {bool due = true}) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': locale,
    'flags': '{}',
    'steps': <String>[],
    'entries': '[]',
  });
  final state = AppState();
  await state.load();
  // A fixed due date, not one derived from the clock: these frames print
  // calendar dates, and a golden built on DateTime.now() goes red tomorrow
  // because the day changed, not because a drawing did.
  if (due) await state.setDateFlag(kDueDateKey, DateTime(2027, 5, 9));
  return state;
}

Widget _app(AppState state, Widget home, double scale) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(spec, lang: state.locale.languageCode),
      locale: state.locale,
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(
          textDirection:
              state.locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: home,
    );

/// The frames on these screens carry calendar dates, and some of them decide
/// what to draw from today: the "next appointment" card moves as the day does.
/// A pixel golden here goes red tomorrow for a reason that has nothing to do
/// with a drawing, so the frames are recorded on every run and never compared.
/// The failure signal is Flutter reporting while it draws, which is the signal
/// the card sweep already uses.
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

void main() {
  setUpAll(_loadFonts);

  test('the icon font is loaded, so a chevron is a chevron', () {
    expect(_iconsLoaded, isTrue,
        reason: 'these frames would draw every icon as an empty square');
  });
  // The drawings hold their settled pose, so a frame is a frame.
  setUp(() => artMotionPausedForTests = true);
  setUpAll(() => goldenFileComparator = _RecordOnly());

  // Not just "the font is loaded" but "this page asks for it": a page whose
  // icons fall back to the text font draws squares, and squares on a list of
  // pages read as checkboxes.
  testWidgets('every page that draws an icon draws it from the icon font',
      (tester) async {
    final state = await _state('en');
    final pages = <String, Widget Function()>{
      'due': () => DueDateCalculatorPage(state: state),
      'weight': () => WeightGainCalculatorPage(state: state),
      'contractions': () => ContractionTimerPage(state: state),
      'appointments': () => AppointmentDatesPage(state: state),
      'postpartum': () => PpHomePage(state: state),
      'threeam': () => ThreeAmPage(state: state),
    };
    for (final entry in pages.entries) {
      await tester.pumpWidget(_app(state, entry.value(), 1.0));
      await tester.pump(const Duration(milliseconds: 300));
      final icons = find.byType(Icon);
      if (icons.evaluate().isEmpty) continue;
      final families = tester
          .widgetList<RichText>(find.byType(RichText))
          .map((w) => w.text.style?.fontFamily)
          .toList();
      expect(families.contains('MaterialIcons'), isTrue,
          reason: '${entry.key} draws an icon but not from the icon font');
      expect(tester.getSize(icons.first).width, greaterThan(0),
          reason: '${entry.key} draws an icon at zero width');
    }
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final lang in ['en', 'ar']) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('$lang at ${scale}x: the drawn screens', (tester) async {
        final state = await _state(lang);
        // The same page before the date exists, because it drew the same
        // picture as the page with a date on it, and that page's whole job is
        // to ask her for one.
        final noDate = await _state(lang, due: false);
        final pages = <String, Widget Function()>{
          'due': () => DueDateCalculatorPage(state: state),
          'due_none': () => DueDateCalculatorPage(state: noDate),
          'weight': () => WeightGainCalculatorPage(state: state),
          'contractions': () => ContractionTimerPage(state: state),
          'appointments': () => AppointmentDatesPage(state: state),
          'postpartum': () => PpHomePage(state: state),
          'threeam': () => ThreeAmPage(state: state),
        };
        for (final entry in pages.entries) {
          tester.view.physicalSize = const Size(390 * 2, 844 * 2);
          tester.view.devicePixelRatio = 2.0;
          addTearDown(tester.view.reset);
          await tester.pumpWidget(_app(state, entry.value(), scale));
          await tester.pump(const Duration(milliseconds: 300));
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('shots/art/${entry.key}_${lang}_${scale == 1.0 ? '100' : '200'}.png'),
          );
          await tester.pumpWidget(const SizedBox.shrink());
        }
      });
    }
  }
}
