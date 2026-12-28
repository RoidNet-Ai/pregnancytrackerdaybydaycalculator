import 'package:material_ui/material_ui.dart';

import '../../core/l10n/strings.dart';
import '../../core/monetize/billing.dart';
import '../../core/monetize/paywall.dart';
import '../../core/monetize/ads_init.dart';
import '../../core/config/app_config.dart';
import '../../core/review/review_prompt.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/region/country.dart';
import '../../core/state/app_state.dart';
import '../../data/app_spec.dart';
import '../about/about_page.dart';
import '../clinic/clinic_sheet_page.dart';

/// The country row's copy lives here rather than in the shared chrome table:
/// "where you will give birth" is this app's sentence, and the shared table is
/// only for words every app in the family can use.
String _countryTitle(String lang) =>
    lang == 'ar' ? 'أين ستلدين' : 'Where you will give birth';
String _countryElsewhere(String lang) =>
    lang == 'ar' ? 'مكان آخر' : 'somewhere else';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    return Scaffold(
      appBar: AppBar(title: Text(t('settings', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          ValueListenableBuilder<bool>(
            valueListenable: Billing.isPro,
            builder: (context, pro, _) => Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.workspace_premium_outlined),
                    title: Text(pro ? t('pro_active', lang) : t('pro_title', lang)),
                    subtitle: Text(
                        pro ? spec.proHeadline(lang) : t('pro_body', lang)),
                    trailing: pro
                        ? const Icon(Icons.check_circle_outline)
                        : const Icon(Icons.chevron_right),
                    onTap: pro ? null : () => showPaywall(context, lang: lang),
                  ),
                  ListTile(
                    leading: const Icon(Icons.assignment_outlined),
                    title: Text(t('sheet_title', lang)),
                    subtitle: Text(t('sheet_tile_body', lang)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => ClinicSheetPage(state: state)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                // The language switch used to sit in a ListTile's trailing
                // slot. On a 320 dp phone the two labels took the whole tile
                // and the layout threw: the screen did not render at all. The
                // switch now has the full width under its own label.
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      t('app_language', lang),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<String>(
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment(value: 'en', label: Text(t('english', lang))),
                        ButtonSegment(value: 'ar', label: Text(t('arabic', lang))),
                      ],
                      selected: {lang},
                      onSelectionChanged: (values) => state.setLocale(values.first),
                    ),
                  ),
                ),
                _CalendarSwitch(state: state),
                ListTile(
                  leading: const Icon(Icons.public),
                  title: Text(_countryTitle(lang)),
                  subtitle: Text(
                      countryFor(state.country)?.name(lang) ??
                          _countryElsewhere(lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (context) => SimpleDialog(
                      title: Text(_countryTitle(lang)),
                      children: [
                        for (final c in kCountries)
                          SimpleDialogOption(
                            onPressed: () {
                              state.setCountry(c.code);
                              Navigator.of(context).pop();
                            },
                            child: Text(c.name(lang)),
                          ),
                      ],
                    ),
                  ),
                ),
                ListTile(
                  title: Text(t('about', lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => AboutPage(state: state)),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.star_outline),
                  title: Text(t('rate_title', lang)),
                  subtitle: Text(t('rate_body', lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => ReviewPrompt.rateNow(),
                ),
                if (lang == 'ar')
                  ListTile(
                    leading: const Icon(Icons.chat_outlined),
                    title: Text(t('contact_whatsapp', lang)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => launchUrl(
                        Uri.parse(AppConfig.getWhatsappUrl(lang)),
                        mode: LaunchMode.externalApplication),
                  )
                else ...[
                  ListTile(
                    leading: const Icon(Icons.mail_outline),
                    title: Text(t('contact_email', lang)),
                    subtitle: const Text(AppConfig.supportEmail),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => launchUrl(
                        Uri.parse(AppConfig.supportEmailUrl),
                        mode: LaunchMode.externalApplication),
                  ),
                  ListTile(
                    leading: const Icon(Icons.chat_outlined),
                    title: Text(t('contact_whatsapp', lang)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => launchUrl(
                        Uri.parse(AppConfig.getWhatsappUrl(lang)),
                        mode: LaunchMode.externalApplication),
                  ),
                ],
                ListTile(
                  leading: const Icon(Icons.restore),
                  title: Text(t('pro_restore', lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Billing.restore(),
                ),
                FutureBuilder<bool>(
                  future: AdsInit.privacyOptionsRequired(),
                  builder: (context, snap) => snap.data == true
                      ? ListTile(
                          leading: const Icon(Icons.privacy_tip_outlined),
                          title: Text(t('privacy_options', lang)),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => AdsInit.showPrivacyOptions(),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text(t('reset', lang)),
              subtitle: Text(spec.name(lang)),
              trailing: TextButton(
                onPressed: () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      content: Text(t('reset_confirm', lang)),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: Text(t('cancel', lang)),
                        ),
                        FilledButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          child: Text(t('delete', lang)),
                        ),
                      ],
                    ),
                  );
                  if (confirmed != true) return;
                  await state.resetAll();
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(t('reset_done', lang))));
                },
                child: Text(t('delete', lang)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(t('offline_note', lang),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 6),
          Text(t('ads_note', lang),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// The calendar switch, and the reason it is a widget of its own.
///
/// The settings page is a pushed route: when the flag changes, the app rebuilds
/// around the route but the route does not redraw itself, so a switch that only
/// wrote the flag would look like it did nothing. This tile owns the rebuild.
class _CalendarSwitch extends StatefulWidget {
  const _CalendarSwitch({required this.state});

  final AppState state;

  @override
  State<_CalendarSwitch> createState() => _CalendarSwitchState();
}

class _CalendarSwitchState extends State<_CalendarSwitch> {
  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              t('calendar', lang),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: 'greg', label: Text(t('gregorian', lang))),
                ButtonSegment(value: 'hijri', label: Text(t('hijri', lang))),
              ],
              selected: {widget.state.calendar},
              onSelectionChanged: (values) async {
                await widget.state.setCalendar(values.first);
                if (mounted) setState(() {});
              },
            ),
          ),
        ),
      ],
    );
  }
}
