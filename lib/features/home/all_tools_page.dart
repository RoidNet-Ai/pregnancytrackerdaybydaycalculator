import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import '../about/about_page.dart';
import '../calculators/appointment_dates.dart';
import '../calculators/calc_common.dart';
import '../calculators/calculators_index.dart';
import '../calculators/contraction_timer.dart';
import '../checklist/checklist_page.dart';
import '../foods/foods_page.dart';
import '../guide/guide_page.dart';
import '../kicks/kicks_page.dart';
import '../names/names_page.dart';
import '../postpartum/postpartum_strings.dart';
import '../postpartum/pp_routes.dart';
import '../program/program_page.dart';
import '../report/report_page.dart';
import '../threeam/threeam_widgets.dart';

/// Tools in simple labeled groups, one door per feature.
///
/// Owner rule 2026-12-29: no long undifferentiated list and no
/// duplicate entry points. Track / Learn / Calculators / After
/// birth / More. Weeks live in the Weeks tab and the log in its
/// tab, so neither is repeated here.
class AllToolsPage extends StatelessWidget {
  const AllToolsPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    var weeksDone = 0;
    for (var w = 0; w < spec.weeks.length; w++) {
      final week = spec.weeks[w];
      if (week.phase != WeekPhase.pregnancy || week.steps.isEmpty) continue;
      var all = true;
      for (var s = 0; s < week.steps.length; s++) {
        if (!state.isStepDone('w${w}s$s')) all = false;
      }
      if (all) weeksDone++;
    }

    Widget group(String title, List<Widget> rows) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel(title),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < rows.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  rows[i],
                ],
              ],
            ),
          ),
        ],
      );
    }

    Widget row(IconData icon, String title, Widget page, {String? subtitle}) {
      return ListTile(
        leading: Icon(icon, size: 28),
        title: Text(title,
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        subtitle: subtitle == null ? null : Text(subtitle),
        trailing: Icon(
            lang == 'ar' ? Icons.chevron_left : Icons.chevron_right, size: 26),
        onTap: () => Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => page)),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(t('tab_tools', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        children: [
          if (state.showExample)
            Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(18, 8, 12, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            t('example_title', lang),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                        Flexible(
                          child: TextButton(
                            onPressed: state.dismissExample,
                            style: TextButton.styleFrom(
                              minimumSize: const Size(0, 44),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                            ),
                            child: Text(t('example_clear', lang),
                                textAlign: TextAlign.end),
                          ),
                        ),
                      ],
                    ),
                    Text(t('example_body', lang),
                        style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          group(t('tools_track', lang), [
            row(Icons.favorite_outline, t('kick_title', lang),
                KicksPage(state: state)),
            row(Icons.timer_outlined, t('contraction_title', lang),
                ContractionTimerPage(state: state)),
            row(Icons.fact_check_outlined, t('checklist_title', lang),
                ChecklistPage(state: state)),
            row(Icons.event_available, t('home_appointments', lang),
                AppointmentDatesPage(state: state)),
          ]),
          group(t('tools_learn', lang), [
            row(Icons.menu_book_outlined, t('guide', lang),
                GuidePage(state: state),
                subtitle: t('guide_hint', lang)),
            if (spec.foods.isNotEmpty)
              row(Icons.local_dining_outlined, t('foods_title', lang),
                  FoodsPage(state: state)),
            row(Icons.child_care, t('names_title', lang),
                NamesPage(state: state),
                subtitle: t('names_free_note', lang)),
          ]),
          const SizedBox(height: gapM),
          ThreeAmTile(state: state),
          group(ct('calc_index_title', lang), [
            row(Icons.calculate_outlined, ct('calc_index_title', lang),
                CalculatorsIndexPage(state: state),
                subtitle: ct('calc_index_note', lang)),
          ]),
          group(pp('title', lang), [
            ListTile(
              leading: const Icon(Icons.child_friendly_outlined, size: 28),
              title: Text(pp('title', lang),
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700)),
              subtitle: Text(pp('hub_note', lang)),
              trailing: Icon(
                  lang == 'ar' ? Icons.chevron_left : Icons.chevron_right,
                  size: 26),
              onTap: () => Navigator.of(context).pushNamed(PpRoutes.home),
            ),
          ]),
          group(t('tools_more', lang), [
            row(
              Icons.trending_up,
              t('your_progress', lang),
              ProgramPage(state: state),
              subtitle: lang == 'ar'
                  ? '${lat(weeksDone)} من 42 ${t('weeks_word', lang)}'
                  : '${lat(weeksDone)} / 42 ${t('weeks_word', lang)}',
            ),
            if (spec.logFields.isNotEmpty)
              row(Icons.summarize_outlined, spec.reportTitle(lang),
                  ReportPage(state: state)),
            row(Icons.info_outline, t('about', lang),
                AboutPage(state: state)),
          ]),
          const SizedBox(height: gapL),
          Text(
            t('offline_note', lang),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
