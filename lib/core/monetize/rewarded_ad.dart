import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';
import 'ads_init.dart';
import 'billing.dart';

/// One rewarded ad, loaded only on the user's tap and shown as soon as
/// it arrives. Never preloaded, never reloaded after a show.
///
/// Request-inflation guard (2026-12-30 audit): callers had no busy
/// guard, so a double tap issued two rewarded loads and could grant
/// twice. A second call while one is in flight now returns false at
/// once and issues no request. A load that takes over 30s is abandoned
/// (disposed on late arrival, never shown over whatever came next).
/// Resolves true only when the reward was earned; never throws and
/// never unlocks on failure/dismissal.
class RewardedAds {
  RewardedAds._();

  static bool _inFlight = false;

  /// True while a rewarded load/show is running (for button state).
  static bool get inFlight => _inFlight;

  static Future<bool> show() async {
    if (_inFlight) {
      debugPrint('${AdsInit.logTag}: rewarded already in flight, no request');
      return false;
    }
    if (kIsWeb || !AdConfig.isConfigured || AdsInit.pro || Billing.isPro.value) {
      return false;
    }
    _inFlight = true;
    try {
      if (!AdsInit.adsReady.value) {
        try {
          await AdsInit.whenReady().timeout(const Duration(seconds: 10));
        } catch (_) {
          return false;
        }
        if (!AdsInit.adsReady.value) return false;
      }
      final done = Completer<bool>();
      var earned = false;
      var abandoned = false;
      void finish(bool value) {
        if (!done.isCompleted) done.complete(value);
      }

      final abandonTimer = Timer(const Duration(seconds: 30), () {
        abandoned = true;
        debugPrint('${AdsInit.logTag}: rewarded load timed out');
        finish(false);
      });
      try {
        debugPrint('${AdsInit.logTag}: rewarded requesting');
        await RewardedAd.load(
          adUnitId: AdConfig.rewardedUnitId,
          request: const AdRequest(nonPersonalizedAds: true),
          rewardedAdLoadCallback: RewardedAdLoadCallback(
            onAdLoaded: (ad) {
              debugPrint('${AdsInit.logTag}: rewarded loaded');
              if (abandoned) {
                ad.dispose();
                return;
              }
              abandonTimer.cancel();
              ad.fullScreenContentCallback = FullScreenContentCallback(
                onAdDismissedFullScreenContent: (ad) {
                  AdsInit.lastFullscreenDismissedAt = DateTime.now();
                  ad.dispose();
                  finish(earned);
                },
                onAdFailedToShowFullScreenContent: (ad, error) {
                  debugPrint(
                      '${AdsInit.logTag}: rewarded show failed ${error.code}');
                  ad.dispose();
                  finish(false);
                },
              );
              debugPrint('${AdsInit.logTag}: rewarded showing');
              ad.show(
                onUserEarnedReward: (_, _) {
                  debugPrint('${AdsInit.logTag}: rewarded earned');
                  earned = true;
                },
              );
            },
            onAdFailedToLoad: (error) {
              abandonTimer.cancel();
              debugPrint(
                  '${AdsInit.logTag}: rewarded load failed ${error.code}');
              finish(false);
            },
          ),
        );
      } catch (e) {
        abandonTimer.cancel();
        debugPrint('${AdsInit.logTag}: rewarded threw $e');
        finish(false);
      }
      return await done.future;
    } finally {
      _inFlight = false;
    }
  }
}
