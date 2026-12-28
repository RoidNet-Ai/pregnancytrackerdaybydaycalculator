import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import '../about/about_page.dart';
import '../calculators/calc_common.dart';
import '../calculators/calculators_index.dart';
import '../checklist/checklist_page.dart';
import '../foods/foods_page.dart';
import '../guide/guide_page.dart';
import '../log/log_page.dart';
import '../postpartum/postpartum_strings.dart';
import '../postpartum/pp_routes.dart';
import '../program/program_page.dart';
import '../report/report_page.dart';
import '../threeam/threeam_widgets.dart';
import '../week/all_weeks_page.dart';

/// Everything that used to be stacked under the week on the home screen.
///
/// The owner's rule is that one page is one screen: the home screen is the
/// week, three doors she uses every day, and nothing else. This page is where
/// "nothing else" went - the index, the progress, the questions at three in
/// the morning, the section list and the offline note - one tap in from the
/// hero's "All tools" line, instead of four and a half screens of scroll
/// underneath it.
class AllToolsPage extends StatelessWidget {
  const AllToolsPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    // How many of the 42 pregnancy weeks have every step ticked. The card used
    // to count steps against the whole plan, so the first thing a new install
    // said was "0 / 155", which reads as homework she is behind on before she
    // has started. A week is the unit she actually thinks in.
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
    return Scaffold(
      appBar: AppBar(title: Text(t('home_all_tools', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          // The checklist lost its own card on the home screen when the two
          // doors the hero already carries came off the page; it lives here
          // with the rest of the index rather than disappearing.
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: const Icon(Icons.fact_check_outlined),
              title: Text(t('checklist_title', lang)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => ChecklistPage(state: state)),
              ),
            ),
          ),
          const SizedBox(height: gapS),
          if (state.showExample) ...[
            const SizedBox(height: gapM),
            // A note about what you are looking at, so it is a tinted ground
            // in the palette's own hue with the ink at full strength. It used
            // to sit on surfaceContainerHighest, which is a neutral mixed from
            // the seed: on the teal it came out a dull sage that read as a
            // disabled control, which is the one thing this banner must not
            // look like.
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withValues(
                      alpha: 0.08,
                    ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(18, 8, 12, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // The way out of the banner sits on its title line rather
                    // than under the paragraph: a button under the last line is
                    // what made this card tall enough to run into the bar at
                    // the bottom of the screen.
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            t('example_title', lang),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                        // The label wraps rather than holding its whole width:
                        // "Clear the example" beside a title in a 320-wide
                        // phone is 48 pixels more than the row has, and a
                        // button that cannot shrink is what overflows. A wrapped
                        // label is a two-line button; an overflowing row is a
                        // broken screen.
                        Flexible(
                          child: TextButton(
                            onPressed: state.dismissExample,
                            style: TextButton.styleFrom(
                              minimumSize: const Size(0, 44),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                            ),
                            child: Text(
                              t('example_clear', lang),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(t('example_body', lang),
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: gapM),
          if (spec.weeks.isNotEmpty) ...[
            const SizedBox(height: gapM),
            // One idea, one line: the count, the bar under it, and the whole
            // card opening the programme. It used to be a pill, a bar and a
            // tonal button for the same idea, and that button was the only
            // pale pink surface in the app - which reads as a disabled field
            // rather than as something to tap.
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProgramPage(state: state),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 10, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(t('your_progress', lang),
                                style: Theme.of(context).textTheme.titleMedium),
                          ),
                          // "6 / 27" reorders to "27 / 6" in a right-to-left
                          // line, so Arabic gets a word instead of a slash.
                          // The count names its unit: "9 / 36" alone leaves
                          // the reader to work out what is counted.
                          // Flexible, because the Arabic count is wider than
                          // the row has room for beside the title at 320 dp:
                          // it overflowed by 6 pixels once the page got short
                          // enough for this card to be laid out. It wraps
                          // instead of pushing the title out of the card.
                          Flexible(
                            child: Text(
                              lang == 'ar'
                                ? '${lat(weeksDone)} من 42 ${t('weeks_word', lang)}'
                                : '${lat(weeksDone)} / 42 ${t('weeks_word', lang)}',
                              textAlign: TextAlign.end,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                            ),
                          ),
                          Icon(Icons.chevron_right,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ProgressLine(
                            value: (weeksDone / 42).clamp(0.0, 1.0)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          // The questions she is holding at three in the morning sit with the
          // week and the progress - what she needs during the pregnancy - and
          // not in the list of utilities at the foot of the page.
          const SizedBox(height: gapM),
          ThreeAmTile(state: state),
          SectionLabel(t('quick_actions', lang)),
          Card(
            child: Column(
              children: [
                if (spec.weeks.any((w) => w.cards.isNotEmpty))
                  ListTile(
                    leading: const Icon(Icons.auto_stories_outlined),
                    title: Text(t('all_weeks', lang)),
                    subtitle: Text(t('all_weeks_note', lang)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => AllWeeksPage(state: state),
                      ),
                    ),
                  ),
                ListTile(
                  leading: const Icon(Icons.calculate_outlined),
                  title: Text(ct('calc_index_title', lang)),
                  subtitle: Text(ct('calc_index_note', lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => CalculatorsIndexPage(state: state),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.child_friendly_outlined),
                  title: Text(pp('title', lang)),
                  subtitle: Text(pp('hub_note', lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).pushNamed(PpRoutes.home),
                ),
                ListTile(
                  leading: const Icon(Icons.menu_book_outlined),
                  title: Text(t('guide', lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => GuidePage(state: state)),
                  ),
                ),
                if (spec.foods.isNotEmpty)
                  ListTile(
                    leading: const Icon(Icons.local_dining_outlined),
                    title: Text(spec.foodTitle(lang)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => FoodsPage(state: state)),
                    ),
                  ),
                if (spec.logFields.isNotEmpty)
                  ListTile(
                    leading: const Icon(Icons.edit_note_outlined),
                    title: Text(t('log', lang)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => LogPage(state: state)),
                    ),
                  ),
                if (spec.logFields.isNotEmpty)
                  ListTile(
                    leading: const Icon(Icons.summarize_outlined),
                    title: Text(spec.reportTitle(lang)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => ReportPage(state: state)),
                    ),
                  ),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(t('about', lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => AboutPage(state: state)),
                  ),
                ),
              ],
            ),
          ),
          SectionLabel(t('start_here', lang)),
          // One card holding the whole list, not one card per row. Each of these
          // used to be its own rounded card with a single line in it, so the
          // bottom of the home screen was a stack of floating labels: more card
          // than content, nineteen times over.
          if (spec.sections.isNotEmpty)
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (var i = 0; i < spec.sections.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      title: Text(spec.sections[i].title(lang)),
                      subtitle: Text(
                        spec.sections[i].subtitle(lang).isEmpty
                            ? '${lat(spec.sections[i].items.length)} ${t('items', lang)}'
                            : spec.sections[i].subtitle(lang),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              SectionPage(section: spec.sections[i], state: state),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          const SizedBox(height: gapL),
          Text(
            t('offline_note', lang),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
