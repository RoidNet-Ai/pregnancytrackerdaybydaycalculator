import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/monetize/ads_init.dart';
import 'core/monetize/billing.dart';
import 'core/state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState();
  await state.load();
  // Neither is awaited: the first frame does not wait on a store or an ad
  // request, and both fail closed. No ids configured means no ads and no
  // purchase button, with every screen working.
  await Billing.start();
  AdsInit.pro = Billing.isPro.value;
  Billing.isPro.addListener(() => AdsInit.pro = Billing.isPro.value);
  // No fullscreen preload: interstitial loads at its natural break,
  // app-open primes on backgrounding (see fullscreen_ads.dart).
  unawaited(AdsInit.start());
  runApp(AppRoot(state: state));
}
