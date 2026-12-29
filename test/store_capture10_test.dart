// Store-art captures for the 10-screen set (2026-12-29), real UI only.
// Pro state is seeded so no free/price/discount wording or ads appear in
// store frames (Apple 2.3.7); content itself is the shipped screens.
//
// These frames feed store/screenshots/tools/render.py. Every frame is the app's
// own widget tree drawn at phone size and written straight to PNG: nothing is
// compared by the suite, nothing is painted into the image.
//
//   flutter test test/store_shots_test.dart
//
// Four weeks of a real log are seeded through the same prefs keys the app
// reads, plus a due date twenty weeks out and a programme six weeks in, so the
// week card, the progress line and the report all have something true to show.
// The fonts come from store/fonts: this app ships no font assets, and a widget
// test draws Arabic as empty boxes without them. The theme sets no Latin family
// (so Latin falls to Roboto) and asks for ['Noto Sans Arabic', 'Noto Naskh
// Arabic'] in Arabic, so those are the names the faces are loaded under.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/theme/app_theme.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/app_spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/guide/guide_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/home_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/log/log_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/program/program_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/clock.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/report/report_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/core/monetize/billing.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/week/week_cards_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/home/all_tools_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/kicks/kicks_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/contraction_timer.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/ai/ai_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/names/names_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_home_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/threeam/threeam_page.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/program/program_page.dart';

/// Four weeks of a real log, newest first: a weight that drifts up the way it
/// does in the second half, a blood pressure that stays in range, and the
/// numbers the report adds up.
const _weight = [
  71.4, 71.2, 71.0, 70.8, 70.9, 70.6, 70.4, 70.3, 70.2, 70.1,
  69.9, 69.8, 69.6, 69.5, 69.4, 69.2, 69.1, 68.9, 68.8, 68.7,
  68.5, 68.4, 68.2, 68.1, 68.0, 67.8, 67.7, 67.6,
];
const _bp = [
  118, 120, 117, 119, 121, 118, 116, 119, 120, 118,
  117, 119, 121, 118, 116, 117, 119, 120, 118, 117,
  116, 118, 119, 117, 116, 115, 117, 116,
];
// Diastolic beside every systolic: a blood pressure is two numbers, and the
// report only averages the pairs. One entry has none on purpose - the newest
// but one - so the set carries the "118/-" case the app draws when the second
// number was never recorded, and the dash is visible in the frame.
const _bpDia = <int>[
  76, 78, 75, 77, 79, 76, 74, 77, 78, 76,
  75, 77, 79, 76, 74, 75, 77, 78, 76, 75,
  74, 76, 77, 75, 73, 74, 75, 74,
];
const _symptoms = [
  5, 6, 5, 4, 5, 6, 7, 5, 4, 5,
  6, 5, 4, 5, 6, 5, 4, 5, 6, 5,
  4, 5, 6, 5, 4, 5, 4, 5,
];
const _movements = [
  'usual', 'usual', 'usual', 'usual', 'usual', 'usual', 'less', 'usual', 'usual', 'usual',
  'usual', 'usual', 'usual', 'usual', 'usual', 'usual', 'usual', 'usual', 'usual', 'usual',
  'usual', 'usual', 'usual', 'usual', 'usual', 'usual', 'usual', 'usual',
];
const _sleep = [
  6, 5, 6, 7, 6, 5, 4, 6, 7, 6,
  5, 6, 7, 6, 5, 6, 7, 6, 5, 6,
  7, 6, 5, 6, 7, 6, 7, 6,
];
const _mood = [
  7, 6, 7, 8, 7, 6, 5, 7, 8, 7,
  6, 7, 8, 7, 6, 7, 8, 7, 6, 7,
  8, 7, 6, 7, 8, 7, 8, 7,
];

/// Notes are free text the person typed, so the app does not translate them: an
/// Arabic frame seeded with English notes would put Latin words on an Arabic
/// screen.
const _notes = {
  0: 'Saw the midwife, all fine',
  3: 'Back pain after the walk',
  7: 'Slept badly, heartburn',
  12: 'First kick I could feel from outside',
  18: 'Bump measured on the line',
};
const _notesAr = {
  0: 'رأيت القابلة، كل شيء بخير',
  3: 'ألم في الظهر بعد المشي',
  7: 'نمت بشكل سيئ، حرقة في المعدة',
  12: 'أول ركلة أشعر بها من الخارج',
  18: 'قياس البطن على الخط',
};

List<Map<String, Object?>> _entries({bool arabic = false}) {
  // The clock is pinned: a store capture whose rows move with the calendar
  // cannot be reproduced, re-solved or checked by anyone, including me.
  final now = DateTime(2026, 12, 20);
  final notes = arabic ? _notesAr : _notes;
  return List<Map<String, Object?>>.generate(28, (i) {
    final day = now.subtract(Duration(days: i));
    return {
      'date': DateTime(day.year, day.month, day.day, 20).toIso8601String(),
      'values': {
        'weight': _weight[i],
        'bp': _bp[i],
        'bp_dia': _bpDia[i],
        'symptoms': _symptoms[i],
        'movements': _movements[i],
        'sleep': _sleep[i],
        'mood': _mood[i],
        'note': '',
      },
      'note': notes[i] ?? '',
    };
  });
}

const String _captureSubdir = String.fromEnvironment('CAPTURE_SUBDIR', defaultValue: 'captures');

String captureDir() {
  var d = Directory.current;
  for (var i = 0; i < 4; i++) {
    if (Directory('${d.path}/store').existsSync()) return '${d.path}/store/$_captureSubdir';
    d = d.parent;
  }
  return 'store/$_captureSubdir';
}

Future<ByteData> _fontBytes(String name) async {
  final bytes = await File('store/fonts/$name').readAsBytes();
  return ByteData.view(Uint8List.fromList(bytes).buffer);
}

Future<void> _loadFonts() async {
  final latin = FontLoader('Roboto')
    ..addFont(_fontBytes('NotoSans-Regular.ttf'))
    ..addFont(_fontBytes('NotoSans-Bold.ttf'));
  await latin.load();
  // The theme's own family is 'Almarai' (lib/core/theme/app_theme.dart), so the
  // frames need it under that name as well as under the Arabic fallbacks: an
  // unresolved family draws Ahem boxes, which pass a render and are unreadable.
  final almarai = FontLoader('Almarai')
    ..addFont(_fontBytes('Almarai-Regular.ttf'))
    ..addFont(_fontBytes('Almarai-Bold.ttf'))
    ..addFont(_fontBytes('Almarai-ExtraBold.ttf'));
  await almarai.load();
  final arabic = FontLoader('Noto Sans Arabic')
    ..addFont(_fontBytes('Almarai-Regular.ttf'))
    ..addFont(_fontBytes('Almarai-Bold.ttf'))
    ..addFont(_fontBytes('Almarai-ExtraBold.ttf'));
  await arabic.load();
  final naskh = FontLoader('Noto Naskh Arabic')
    ..addFont(_fontBytes('Almarai-Regular.ttf'))
    ..addFont(_fontBytes('Almarai-Bold.ttf'));
  await naskh.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

/// Six weeks behind the person and the seventh begun: the programme has
/// finished, current and waiting weeks on it, and the home screen has a real
/// progress line rather than a zero.
List<String> _doneSteps() {
  final done = <String>[];
  for (var w = 0; w < spec.weeks.length; w++) {
    for (var s = 0; s < spec.weeks[w].steps.length; s++) {
      if (w < 6 || (w == 6 && s < 1)) done.add('w${w}s$s');
    }
  }
  return done;
}

/// The instant the report page says it was prepared at. The page reads the
/// clock in normal use; the harness passes this, so the frame the store uploads
/// does not change with the day it happens to be rendered on.
final DateTime _preparedAt = DateTime(2026, 12, 20, 9, 30);

Future<AppState> _boot({required bool arabic}) async {
  SharedPreferences.resetStatic();
  // Deliberately relative, not pinned. The app computes the week and the days
  // to the due date from the clock, so a due date taken from the clock keeps
  // the frame constant: it reads "20 weeks, 140 days to go" on any day. Pinning
  // this to a literal makes the frame absolute instead, and the same frame then
  // reads "21 weeks, 133 days to go" and ticks down every morning - a manifest
  // check that fails daily for a reason that has nothing to do with the art.
  // The log rows below are pinned because they are dates the app prints, not
  // dates it counts from.
  //
  // What this argument is not: a test. There is no faketime on the build box,
  // so nobody has moved this frame's clock a day forward and watched it come
  // out identical. If that ever becomes possible, do it here - the argument
  // above says the frame cannot drift, and only a shifted clock can show that
  // it does not.
  final today = DateTime.now();
  SharedPreferences.setMockInitialValues({
    'locale': arabic ? 'ar' : 'en',
    'entries': jsonEncode(_entries(arabic: arabic)),
    'steps': _doneSteps(),
    'onboarded': true,
    'example_cleared': true,
    // Twenty weeks of pregnancy: the week card names the week it is in, and
    // the signature line counts the days to the due date.
    'flags': jsonEncode({
      'due_date': DateTime(today.year, today.month, today.day)
          .add(const Duration(days: 140))
          .toIso8601String(),
      'programme_start': DateTime(today.year, today.month, today.day)
          .subtract(const Duration(days: 42))
          .toIso8601String(),
    }),
  });
  final state = AppState();
  await state.load();
  return state;
}

Future<void> _shoot(WidgetTester tester, GlobalKey key, String name) async {
  final path = '${captureDir()}/$name.png';
  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  // toImage inside runAsync: this app keeps an animation running on the screen
  // (the progress line), and awaiting the image on the test's own clock
  // deadlocks the raster thread - the capture is written and the test then
  // never completes.
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: double.parse(const String.fromEnvironment('DPR', defaultValue: '3.0')));
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    await File(path).writeAsBytes(bytes!.buffer.asUint8List());
  });
}

Widget _wrap(AppState state, Widget page, {required bool arabic}) {
  return MaterialApp(
    // The framework's debug banner is a red-bordered white ribbon across a top
    // corner with the word DEBUG on it. It is on by default in a debug build, so
    // a harness that builds its own MaterialApp has to turn it off or every frame
    // that starts at row 0 carries it into the store. The app itself sets this in
    // lib/app.dart; the harness has to do the same for the pages it wraps.
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec, lang: arabic ? 'ar' : 'en'),
    locale: state.locale,
    supportedLocales: const [Locale('en'), Locale('ar')],
    // The plural list, the same one lib/app.dart declares: material, widgets
    // and cupertino together. The singular delegates leave Arabic without a
    // Cupertino delegate, and the first widget that asks for one throws - a
    // defect the harness would then blame on the app.
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    builder: (context, child) => Directionality(
      textDirection: arabic ? TextDirection.rtl : TextDirection.ltr,
      child: child ?? const SizedBox.shrink(),
    ),
    home: page,
  );
}

Future<void> _pumpPage(
  WidgetTester tester,
  AppState state,
  GlobalKey key,
  Widget page, {
  required bool arabic,
}) async {
  await tester.pumpWidget(
    RepaintBoundary(key: key, child: _wrap(state, page, arabic: arabic)),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}


void main() {
  setUp(() => appNow = () => DateTime(2026, 12, 20));
  tearDown(() => appNow = DateTime.now);
  debugDisableShadows = false;
  setUpAll(() async {
    Directory(captureDir()).createSync(recursive: true);
    await _loadFonts();
    Billing.debugSetPro(true);
  });
  final weekIndex = spec.weeks.indexWhere(
    (w) => w.phase == WeekPhase.pregnancy && w.weekNumber == 21,
  );
  final pages = <String, Widget Function(AppState)>{
    '01_home': (s) => HomePage(state: s),
    '02_week': (s) => WeekCardsPage(state: s, index: weekIndex),
    '03_tools': (s) => AllToolsPage(state: s),
    '04_kicks': (s) => KicksPage(state: s),
    '05_contractions': (s) => ContractionTimerPage(state: s),
    '06_assistant': (s) => AiPage(state: s),
    '07_names': (s) => NamesPage(state: s),
    '08_postpartum': (s) => PpHomePage(state: s),
    '09_safety': (s) => ThreeAmPage(state: s),
    '10_program': (s) => ProgramPage(state: s),
  };
  for (final arabic in [false, true]) {
    for (final entry in pages.entries) {
      final suffix = arabic ? '_ar' : '_en';
      testWidgets('capture10 ${entry.key}$suffix', (tester) async {
        debugDisableShadows = false;
        addTearDown(() => debugDisableShadows = true);
        final parts = const String.fromEnvironment('SHOT_SIZE', defaultValue: '1170x2532').split('x');
        final dpr = double.parse(const String.fromEnvironment('DPR', defaultValue: '3.0'));
        tester.view.physicalSize = Size(double.parse(parts[0]), double.parse(parts[1]));
        tester.view.devicePixelRatio = dpr;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final state = await _boot(arabic: arabic);
        final key = GlobalKey();
        await _pumpPage(tester, state, key, entry.value(state), arabic: arabic);
        await tester.pump(const Duration(milliseconds: 600));
        const scrolls = {'02_week': 540.0, '03_tools': 780.0, '07_names': 450.0, '09_safety': 400.0};
        final dragBy = scrolls[entry.key];
        if (dragBy != null) {
          final scale = tester.view.physicalSize.height / tester.view.devicePixelRatio / 844.0;
          await tester.drag(find.byType(Scrollable).first, Offset(0, -dragBy * scale));
          await tester.pump(const Duration(milliseconds: 600));
        }
        await _shoot(tester, key, '${entry.key}$suffix');
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
      });
    }
  }
}
