import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import 'ad_config.dart';
import 'ads_init.dart';
import 'billing.dart';

/// Anchored adaptive banner pinned above the slim bottom bar. Zero
/// height until an ad actually loads — no grey box, no reserved
/// space, Pro sees nothing.
///
/// Request-inflation guard (2026-12-30 audit): one request per banner
/// instance, ever. A failure collapses the slot for the session
/// instead of re-requesting on the next adsReady/Pro notification,
/// and buying Pro disposes the loaded ad.
class AdBanner extends StatefulWidget {
  const AdBanner({super.key});

  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  BannerAd? _ad;
  bool _loaded = false;
  bool _requested = false;

  @override
  void initState() {
    super.initState();
    if (AdConfig.captureMode) return;
    AdsInit.adsReady.addListener(_onChange);
    Billing.isPro.addListener(_onChange);
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    AdsInit.adsReady.removeListener(_onChange);
    Billing.isPro.removeListener(_onChange);
    _ad?.dispose();
    super.dispose();
  }

  void _onChange() {
    if (!mounted) return;
    if (Billing.isPro.value) {
      _ad?.dispose();
      _ad = null;
      _loaded = false;
    } else if (AdsInit.adsReady.value && !_requested) {
      _load();
    }
    setState(() {});
  }

  Future<void> _load() async {
    if (!mounted ||
        _requested ||
        !AdsInit.adsReady.value ||
        Billing.isPro.value) {
      return;
    }
    if (!AdConfig.isUsable(AdConfig.bannerUnitId)) return;
    _requested = true;
    final width = MediaQuery.sizeOf(context).width.truncate();
    final size = await AdSize.getLargeAnchoredAdaptiveBannerAdSizeWithOrientation(
          Orientation.portrait,
          width,
        ) ??
        AdSize.banner;
    if (!mounted || Billing.isPro.value) return;
    final ad = BannerAd(
      size: size,
      adUnitId: AdConfig.bannerUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          debugPrint('${AdsInit.logTag}: banner loaded');
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('${AdsInit.logTag}: banner load failed ${error.code}');
          ad.dispose();
          if (mounted) {
            setState(() {
              _ad = null;
              _loaded = false;
            });
          }
          // _requested stays true: collapsed, no re-request loop.
        },
      ),
    );
    _ad = ad;
    debugPrint('${AdsInit.logTag}: banner requesting');
    await ad.load();
  }

  @override
  Widget build(BuildContext context) {
    if (AdConfig.captureMode) return const SizedBox.shrink();
    final ad = _ad;
    if (ad == null || !_loaded || Billing.isPro.value) {
      return const SizedBox.shrink();
    }
    return Container(
      color: Theme.of(context).colorScheme.surface,
      alignment: Alignment.center,
      width: double.infinity,
      height: ad.size.height.toDouble(),
      child: SizedBox(
        width: ad.size.width.toDouble(),
        height: ad.size.height.toDouble(),
        child: AdWidget(ad: ad),
      ),
    );
  }
}
