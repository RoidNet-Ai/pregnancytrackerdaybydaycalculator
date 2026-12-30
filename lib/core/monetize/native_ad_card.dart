import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import 'ad_config.dart';
import 'ads_init.dart';
import 'billing.dart';

/// Native ad in a list, labelled Ad / إعلان, rendered by the app's own
/// platform factory (id `listTile`) so the main image/video asset shows
/// in a real MediaView bound to mediaContent. Collapses until loaded,
/// on failure, and for Pro.
///
/// Request-inflation guard (2026-12-30 audit): this card used to load
/// in initState. Both lists that hold it are plain ListViews whose
/// children are all built at once, so the Today card requested an ad
/// at startup far below the fold (and inside an IndexedStack tab the
/// user may never open). It now requests only when the card is within
/// one screenful of the viewport, once ever per card instance — a
/// failure is final for that instance, never a retry loop.
class NativeAdCard extends StatefulWidget {
  const NativeAdCard({super.key, required this.lang});
  final String lang;

  @override
  State<NativeAdCard> createState() => _NativeAdCardState();
}

class _NativeAdCardState extends State<NativeAdCard> {
  NativeAd? _ad;
  bool _loaded = false;
  bool _requested = false;
  ScrollPosition? _position;

  @override
  void initState() {
    super.initState();
    Billing.isPro.addListener(_onProChange);
    WidgetsBinding.instance.addPostFrameCallback((_) => _watchViewport());
  }

  @override
  void dispose() {
    Billing.isPro.removeListener(_onProChange);
    _position?.removeListener(_checkViewport);
    _ad?.dispose();
    super.dispose();
  }

  void _onProChange() {
    if (Billing.isPro.value) {
      _ad?.dispose();
      _ad = null;
      _loaded = false;
    }
    if (mounted) setState(() {});
  }

  void _watchViewport() {
    if (!mounted || _requested) return;
    final scrollable = Scrollable.maybeOf(context);
    if (scrollable != null && _position == null) {
      _position = scrollable.position;
      _position!.addListener(_checkViewport);
    }
    _checkViewport();
  }

  /// Load only when the card is on screen or within 300dp below it.
  void _checkViewport() {
    if (!mounted || _requested) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final screenHeight = MediaQuery.sizeOf(context).height;
    if (top <= screenHeight + 300 && top + box.size.height >= -300) {
      _position?.removeListener(_checkViewport);
      AdsInit.whenReady().then((_) {
        if (mounted) _load();
      });
    }
  }

  Future<void> _load() async {
    if (_requested || !mounted || kIsWeb || AdsInit.pro || Billing.isPro.value) {
      return;
    }
    if (!AdConfig.isConfigured || !AdsInit.adsReady.value) return;
    _requested = true;
    try {
      final ad = NativeAd(
        adUnitId: AdConfig.nativeUnitId,
        factoryId: 'listTile',
        request: const AdRequest(nonPersonalizedAds: true),
        listener: NativeAdListener(
          onAdLoaded: (_) {
            debugPrint('${AdsInit.logTag}: native loaded');
            if (mounted) setState(() => _loaded = true);
          },
          onAdFailedToLoad: (ad, error) {
            debugPrint('${AdsInit.logTag}: native load failed ${error.code}');
            ad.dispose();
            _ad = null;
            // _requested stays true: no retry for this card instance.
          },
        ),
      );
      _ad = ad;
      debugPrint('${AdsInit.logTag}: native requesting');
      await ad.load();
    } catch (e) {
      debugPrint('${AdsInit.logTag}: native load threw $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    if (!_loaded || ad == null || AdsInit.pro || Billing.isPro.value) {
      // A 1dp anchor so the viewport check has a position to measure;
      // visually collapsed, no reserved ad space.
      return const SizedBox(height: 1);
    }
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                widget.lang == 'ar' ? 'إعلان' : 'Ad',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(height: 300, child: AdWidget(ad: ad)),
          ],
        ),
      ),
    );
  }
}
