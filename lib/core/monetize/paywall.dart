import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';
import '../l10n/strings.dart';
import 'billing.dart';
import 'iap_config.dart';

/// Opens the Pro paywall. Closing it immediately shows the discount
/// offer with real discount products/prices; closing that returns
/// (home after onboarding). Owner rule 2026-12-15, all apps.
Future<void> showPaywall(BuildContext context, {required String lang}) async {
  if (Billing.isPro.value) return;
  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => PaywallPage(lang: lang),
    ),
  );
}

class PaywallPage extends StatefulWidget {
  const PaywallPage({super.key, required this.lang, this.discount = false});
  final String lang;
  final bool discount;

  @override
  State<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends State<PaywallPage> {
  List<Package> _packages = const [];
  Package? _selected;
  bool _loading = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    Billing.packages(discount: widget.discount).then((value) {
      if (!mounted) return;
      setState(() {
        _packages = value;
        _selected = _preferred(value);
        _loading = false;
      });
    });
  }

  Package? _preferred(List<Package> packages) {
    for (final id in [
      IapConfig.yearlyDiscount,
      IapConfig.yearly,
      IapConfig.lifetimeDiscount,
      IapConfig.lifetime,
    ]) {
      for (final p in packages) {
        final sid = p.storeProduct.identifier;
        if (sid == id || sid.startsWith('$id:') || sid.endsWith('.$id')) {
          return p;
        }
      }
    }
    return packages.isEmpty ? null : packages.first;
  }

  String _periodLabel(Package p, String lang) {
    final sid = p.storeProduct.identifier;
    if (sid.contains('monthly')) return t('pro_monthly', lang);
    if (sid.contains('yearly')) return t('pro_yearly', lang);
    return t('pro_lifetime', lang);
  }

  Future<void> _close() async {
    if (widget.discount || Billing.isPro.value) {
      Navigator.of(context).pop();
      return;
    }
    // First paywall closed: the discount offer appears immediately.
    // Push (not pushReplacement): replacement completes the caller's
    // future early, onboarding then completes and the root gate
    // rebuilds, which tore the discount route down and exited the
    // app to the launcher on a real device. Keeping this route under
    // the discount means the caller only continues after both close.
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => PaywallPage(lang: widget.lang, discount: true),
      ),
    );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _buy() async {
    final package = _selected;
    if (package == null || _busy) return;
    setState(() => _busy = true);
    final ok = await Billing.purchase(package);
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t('pro_thanks', widget.lang))),
      );
    }
  }

  Future<void> _restore() async {
    if (_busy) return;
    setState(() => _busy = true);
    final ok = await Billing.restore();
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.lang;
    final theme = Theme.of(context);
    final benefits = <(IconData, String)>[
      (Icons.block, t('pro_no_ads', lang)),
      (Icons.auto_awesome, t('pro_ai', lang)),
      (Icons.favorite, t('pro_names', lang)),
      (Icons.assignment, t('pro_all_weeks', lang)),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: IconButton(
                icon: const Icon(Icons.close, size: 30),
                tooltip: t('close', lang),
                onPressed: _close,
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFCE4A66), Color(0xFF9A5A85)],
                        begin: AlignmentDirectional.topStart,
                        end: AlignmentDirectional.bottomEnd,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.workspace_premium,
                            color: Colors.white, size: 44),
                        const SizedBox(height: 10),
                        Text(
                          widget.discount
                              ? t('pro_discount_title', lang)
                              : t('pro_title', lang),
                          style: theme.textTheme.headlineMedium
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.discount
                              ? t('pro_discount_body', lang)
                              : t('pro_body', lang),
                          style: theme.textTheme.bodyLarge
                              ?.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  for (final (icon, text) in benefits)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 21,
                            backgroundColor:
                                theme.colorScheme.primary.withValues(alpha: 0.12),
                            child: Icon(icon,
                                color: theme.colorScheme.primary, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(text, style: theme.textTheme.titleMedium),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: theme.colorScheme.primary.withValues(alpha: 0.07),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t('free_title', lang),
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 6),
                        Text(t('free_body', lang),
                            style: theme.textTheme.bodyLarge
                                ?.copyWith(height: 1.5)),
                        const SizedBox(height: 14),
                        Text(t('pro_adds_title', lang),
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 6),
                        Text(t('pro_adds_body', lang),
                            style: theme.textTheme.bodyLarge
                                ?.copyWith(height: 1.5)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (_loading)
                    const Center(child: CircularProgressIndicator())
                  else if (_packages.isEmpty)
                    Text(
                      t('pro_unavailable', lang),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge,
                    )
                  else
                    for (final package in _packages)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => setState(() => _selected = package),
                          child: Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                width: _selected == package ? 3 : 1.5,
                                color: _selected == package
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.outlineVariant,
                              ),
                              color: _selected == package
                                  ? theme.colorScheme.primary
                                      .withValues(alpha: 0.07)
                                  : theme.colorScheme.surface,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _selected == package
                                      ? Icons.check_circle
                                      : Icons.circle_outlined,
                                  color: theme.colorScheme.primary,
                                  size: 28,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _periodLabel(package, lang),
                                    style: theme.textTheme.titleLarge,
                                  ),
                                ),
                                Text(
                                  package.storeProduct.priceString,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton(
                    onPressed: _busy || _selected == null ? null : _buy,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(60),
                      textStyle: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w800),
                    ),
                    child: Text(
                        _busy ? t('pro_wait', lang) : t('pro_buy', lang)),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: _busy ? null : _restore,
                        child: Text(t('pro_restore', lang)),
                      ),
                      TextButton(
                        onPressed: () => launchUrl(
                            Uri.parse(AppConfig.termsOfUseUrl),
                            mode: LaunchMode.externalApplication),
                        child: Text(t('terms', lang)),
                      ),
                      TextButton(
                        onPressed: () => launchUrl(
                            Uri.parse(AppConfig.privacyPolicyUrl),
                            mode: LaunchMode.externalApplication),
                        child: Text(t('privacy', lang)),
                      ),
                    ],
                  ),
                  Text(
                    t('pro_fine', lang),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
