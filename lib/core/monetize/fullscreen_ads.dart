import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';
import 'ads_init.dart';
import 'billing.dart';

/// Fullscreen ads, loaded only when a show is actually near.
///
/// Request-inflation guard (2026-12-30 audit): the rebuilt code used to
/// preload interstitial + app-open at startup (from two call sites, with
/// no in-flight guard, so a second call while loading issued duplicate
/// requests) and reload immediately after every dismiss, so most loads
/// never became impressions. Now:
///  * interstitial loads at the natural break itself and shows as soon
///    as it arrives, only while that break is still fresh;
///  * app-open loads when the app goes to background (the next resume
///    is the show) and is shown on warm resume, never cold start;
///  * one in-flight request per format, ever;
///  * no reload after dismiss/failure — the next show intent loads;
///  * a failed load cools down before the next intent may retry.
/// Pro gets neither. Health-safe: never inside the check-in wizard,
/// never on the report/export screen, never mid-task.
class FullscreenAds {
  FullscreenAds._();

  static InterstitialAd? _interstitial;
  static AppOpenAd? _appOpen;
  static DateTime? _appOpenLoadedAt;
  static DateTime? _lastInterstitialShownAt;
  static bool _interstitialLoading = false;
  static bool _appOpenLoading = false;
  static DateTime? _interstitialFailedAt;
  static DateTime? _appOpenFailedAt;
  static bool _showing = false;

  static const Duration _interstitialCooldown = Duration(minutes: 3);
  static const Duration _failureCooldown = Duration(seconds: 60);
  static const Duration _showIntentWindow = Duration(seconds: 10);
  static const Duration _appOpenExpiry = Duration(hours: 4);

  static bool get _eligible =>
      !kIsWeb &&
      AdConfig.isConfigured &&
      AdsInit.adsReady.value &&
      !AdsInit.pro &&
      !Billing.isPro.value;

  static bool _coolingDown(DateTime? failedAt) =>
      failedAt != null &&
      DateTime.now().difference(failedAt) < _failureCooldown;

  /// Drop any loaded fullscreen ad (Pro bought, consent withdrawn).
  static void disposeLoaded() {
    _interstitial?.dispose();
    _interstitial = null;
    _appOpen?.dispose();
    _appOpen = null;
    _appOpenLoadedAt = null;
  }

  /// Natural break reached (returned from a door page): load now and
  /// show on arrival if the break is still fresh. No preload, so a
  /// session with no break issues no interstitial request at all.
  static void maybeShowInterstitial() {
    if (!_eligible || _showing || _interstitialLoading) return;
    final now = DateTime.now();
    final last = _lastInterstitialShownAt;
    if (last != null && now.difference(last) < _interstitialCooldown) return;
    if (_coolingDown(_interstitialFailedAt)) return;
    final ready = _interstitial;
    if (ready != null) {
      _interstitial = null;
      _showInterstitial(ready);
      return;
    }
    _interstitialLoading = true;
    debugPrint('${AdsInit.logTag}: interstitial requesting');
    InterstitialAd.load(
      adUnitId: AdConfig.interstitialUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialLoading = false;
          debugPrint('${AdsInit.logTag}: interstitial loaded');
          final fresh = DateTime.now().difference(now) <= _showIntentWindow;
          if (fresh && _eligible && !_showing) {
            _showInterstitial(ad);
          } else {
            // Break already passed: keep for the next break instead of
            // interrupting whatever the user moved on to.
            _interstitial = ad;
          }
        },
        onAdFailedToLoad: (error) {
          _interstitialLoading = false;
          _interstitialFailedAt = DateTime.now();
          debugPrint(
              '${AdsInit.logTag}: interstitial load failed ${error.code}');
        },
      ),
    );
  }

  static void _showInterstitial(InterstitialAd ad) {
    _showing = true;
    _lastInterstitialShownAt = DateTime.now();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        AdsInit.lastFullscreenDismissedAt = DateTime.now();
        _showing = false;
        ad.dispose();
        // No reload: the next natural break loads its own ad.
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _showing = false;
        ad.dispose();
      },
    );
    debugPrint('${AdsInit.logTag}: interstitial showing');
    ad.show();
  }

  /// App went to background: the next warm resume is the app-open show,
  /// so this is the one moment a load is near its impression.
  static void primeAppOpen() {
    if (!_eligible || _appOpenLoading) return;
    if (_coolingDown(_appOpenFailedAt)) return;
    final loadedAt = _appOpenLoadedAt;
    if (_appOpen != null &&
        loadedAt != null &&
        DateTime.now().difference(loadedAt) <= _appOpenExpiry) {
      return;
    }
    _appOpen?.dispose();
    _appOpen = null;
    _appOpenLoadedAt = null;
    _appOpenLoading = true;
    debugPrint('${AdsInit.logTag}: appOpen requesting');
    AppOpenAd.load(
      adUnitId: AdConfig.appOpenUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          _appOpenLoading = false;
          debugPrint('${AdsInit.logTag}: appOpen loaded');
          if (_eligible) {
            _appOpen = ad;
            _appOpenLoadedAt = DateTime.now();
          } else {
            ad.dispose();
          }
        },
        onAdFailedToLoad: (error) {
          _appOpenLoading = false;
          _appOpenFailedAt = DateTime.now();
          debugPrint('${AdsInit.logTag}: appOpen load failed ${error.code}');
        },
      ),
    );
  }

  static void maybeShowAppOpen(Duration backgroundFor) {
    if (!_eligible || _showing) {
      debugPrint(
          '${AdsInit.logTag}: appOpen skipped eligible=$_eligible showing=$_showing');
      return;
    }
    if (backgroundFor < const Duration(seconds: 15)) {
      debugPrint(
          '${AdsInit.logTag}: appOpen skipped short background ${backgroundFor.inSeconds}s');
      return;
    }
    final dismissed = AdsInit.lastFullscreenDismissedAt;
    if (dismissed != null &&
        DateTime.now().difference(dismissed) < const Duration(seconds: 30)) {
      debugPrint('${AdsInit.logTag}: appOpen cooldown after fullscreen ad');
      return;
    }
    final ad = _appOpen;
    final loadedAt = _appOpenLoadedAt;
    if (ad == null || loadedAt == null) {
      // Nothing primed (e.g. ads became ready while backgrounded):
      // do not request now — a load after resume would either show
      // late over the user's first tap or never show at all.
      debugPrint('${AdsInit.logTag}: appOpen not primed, no request');
      return;
    }
    if (DateTime.now().difference(loadedAt) > _appOpenExpiry) {
      ad.dispose();
      _appOpen = null;
      _appOpenLoadedAt = null;
      return;
    }
    _appOpen = null;
    _appOpenLoadedAt = null;
    _showing = true;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        AdsInit.lastFullscreenDismissedAt = DateTime.now();
        _showing = false;
        ad.dispose();
        // No reload: primed again on the next backgrounding.
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _showing = false;
        ad.dispose();
      },
    );
    debugPrint('${AdsInit.logTag}: appOpen showing');
    ad.show();
  }
}
