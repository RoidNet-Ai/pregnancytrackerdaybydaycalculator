/// The names the landing screen pushes, so the wiring is one commit in one
/// place and not a string typed into two screens.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import 'pp_baby_page.dart';
import 'pp_danger_page.dart';
import 'pp_days_page.dart';
import 'pp_feeding_page.dart';
import 'pp_home_page.dart';
import 'pp_milk_page.dart';
import 'pp_mood_page.dart';
import 'pp_recovery_page.dart';
import 'pp_sleep_page.dart';

/// The route names this half of the app owns.
class PpRoutes {
  const PpRoutes._();

  static const String home = '/postpartum';
  static const String days = '/postpartum/days';
  static const String recovery = '/postpartum/recovery';
  static const String feeding = '/postpartum/feeding';
  static const String milk = '/postpartum/milk';
  static const String mood = '/postpartum/mood';
  static const String danger = '/postpartum/danger';
  static const String baby = '/postpartum/baby';
  static const String sleep = '/postpartum/sleep';
}

/// The builders, for `onGenerateRoute` or a `routes:` map.
Map<String, WidgetBuilder> ppRouteTable(AppState state) => {
      PpRoutes.home: (_) => PpHomePage(state: state),
      PpRoutes.days: (_) => PpDaysPage(state: state),
      PpRoutes.recovery: (_) => PpRecoveryPage(state: state),
      PpRoutes.feeding: (_) => PpFeedingPage(state: state),
      PpRoutes.milk: (_) => PpMilkPage(state: state),
      PpRoutes.mood: (_) => PpMoodPage(state: state),
      PpRoutes.danger: (_) => PpDangerPage(state: state),
      PpRoutes.baby: (_) => PpBabyPage(state: state),
      PpRoutes.sleep: (_) => PpSleepPage(state: state),
    };
