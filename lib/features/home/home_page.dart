import 'package:material_ui/material_ui.dart';

import '../../core/art/home_hero.dart';
import '../../core/calendar/hijri.dart';
import '../../core/l10n/digits.dart';
import '../../core/monetize/ad_banner.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import '../about/about_page.dart';
import '../calculators/calc_common.dart';
import '../calculators/appointment_dates.dart';
import '../calculators/calculators_index.dart';
import '../checklist/checklist_page.dart';
import '../foods/foods_page.dart';
import '../week/all_weeks_page.dart';
import '../guide/guide_page.dart';
import '../kicks/kicks_page.dart';
import '../log/log_page.dart';
import '../postpartum/postpartum_strings.dart';
import '../postpartum/pp_routes.dart';
import '../program/program_page.dart';
import '../report/report_page.dart';
import '../settings/settings_page.dart';
import '../signature/gestation.dart';
import '../signature/signature_section.dart';
import '../threeam/threeam_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.state});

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
      appBar: AppBar(
        // The bar carries the short name, not the listing's title. At 100% the
        // full name took 520 of 780 pixels and wedged the two icons into what
        // was left; a store listing name was doing a UI job in a place with no
        // room for it. The full name lives in About.
        //
        // The bar also stops growing where the title does. Material clamps an
        // app bar title to 134% of its size (see _kMaxTitleTextScaleFactor in
        // the framework), so a bar that kept growing past that would be a tall
        // empty band over a title that had stopped.
        toolbarHeight: 56 *
            (MediaQuery.textScalerOf(context).scale(14) / 14).clamp(1.0, 1.34),
        title: Text(
          shortName(lang),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (spec.redFlags.isNotEmpty)
            IconButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => _RedFlagPage(lang: lang)),
              ),
              // Teal, not red. Red is this app's urgency colour and it
              // belongs to the page that has something to act on; a red icon
              // sitting in the chrome of a calm screen teaches her to stop
              // seeing red.
              icon: Icon(
                Icons.health_and_safety_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
              tooltip: t('red_flags', lang),
            ),
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => SettingsPage(state: state)),
            ),
            icon: const Icon(Icons.settings_outlined),
            tooltip: t('settings', lang),
          ),
        ],
      ),
      // The one banner in the app: pinned under the content, outside the
      // scroll, and zero height until an ad actually loads, so it never
      // reserves a grey box or shifts the screen.
      bottomNavigationBar: const AdBanner(),
      body: ListView(
        // A wider margin than the usual 16: text that starts almost at the
        // glass is the other half of why a dense page reads as uncomfortable.
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
        children: [
          // Today's date in the Hijri calendar, when that is the calendar the
          // person chose. Nothing is printed for the Gregorian choice: the phone
          // already shows that date, and a second copy of it is noise.
          if (state.calendar == 'hijri')
            Padding(
              padding: const EdgeInsets.only(bottom: gapS),
              child: Text(
                '${t('today', lang)}: ${hijriLabel(DateTime.now(), lang)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          if (spec.hasSignature) ...[
            // No label above the week. The numeral, the date it is counted from
            // and the week's own sentence say where she is; a heading that
            // announces the heading under it was the first thing to go when the
            // owner said the screen scrolled.
            // With a date the section's week view is the drawn hero instead of a
            // card: the same week, the same figure the week page carries, and
            // the one question still on the page when there is no date at all.
            if (_weekStartFor(state) != null)
              _hero(context, state, _weekStartFor(state)!)
            else
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: SignatureSection(state: state),
                ),
              ),
          ],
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
          // The appointments list and the kick counter, both one tap from the
          // home screen: they are reached for on a day that matters, not
          // browsed, so neither belongs behind a menu.
          // One card, two destinations side by side. Two stacked rows read as
          // the beginning of a list nobody finished; a pair of tiles reads as a
          // designed home. The labels are the same words at the same size - a
          // label that needs two lines in a tile gets two lines, and is never
          // shrunk to fit one.
          Card(
            clipBehavior: Clip.antiAlias,
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _ToolTile(
                      icon: Icons.fact_check_outlined,
                      label: t('checklist_title', lang),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => ChecklistPage(state: state)),
                      ),
                    ),
                  ),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: Theme.of(context)
                        .colorScheme
                        .outlineVariant
                        .withValues(alpha: 0.5),
                  ),
                  Expanded(
                    child: _ToolTile(
                      icon: Icons.touch_app_outlined,
                      label: t('kick_title', lang),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => KicksPage(state: state)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // The red flags used to sit here, third on a screen a woman sees
          // before she has entered anything: a warning before the app had said
          // one useful thing. It is in the app bar now, one tap from every
          // screen, which is where a safety net belongs - reachable, not
          // shouting.
          // This app already knows the week, from the due date in the card
          // above. The kit's week card asked the person to set a separate
          // start date and count from it, which would have been a second,
          // disagreeing answer to the same question.
          if (spec.weeks.isNotEmpty && !spec.hasSignature) ...[
            const SizedBox(height: 4),
            // The screen he asked for: the week inside a drawn page rather than
            // a number on a card. The date the count runs from is the one the
            // card below already used - the programme start - and only when that
            // is missing does it come off the due date, through the same
            // conversion the rest of the app uses. With neither, there is no week
            // to draw and the card that asks for a date stays where it was.
            if (_weekStartFor(state) != null)
              _hero(context, state, _weekStartFor(state)!)
            else
              _WeekCard(state: state),
          ],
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

class _RedFlagPage extends StatelessWidget {
  const _RedFlagPage({required this.lang});
  final String lang;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The one page in the app that is allowed to shout. Its colour is the
    // error colour, which is the same red in every palette: a warning that
    // changed hue with a theme would not be a warning.
    final alert = theme.colorScheme.error;
    return Scaffold(
      // White behind the words, like every page that is read rather than
      // scanned, so the pale red grounds are the only colour on the screen.
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(t('red_flags', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          for (final item in spec.redFlags)
            TintBlock(
              label: item.title(lang),
              accent: alert,
              tint: alert.withValues(alpha: 0.06),
              labelStyle: theme.textTheme.titleMedium,
              // Two of the five say call now rather than call today. The mark
              // is the only difference between them: same ground, same red
              // heading, same ink, same size, so nothing on the page reads as
              // the safe one.
              mark: item.now,
              markGutter: true,
              child: Text(item.body(lang), style: theme.textTheme.bodyLarge),
            ),
        ],
      ),
    );
  }
}


/// Which week of the programme the person is in, worked out from a start date,
/// and the next step of that week. The programme page is the reference; this
/// card is the only thing most days need.
  /// The week, drawn. One place builds it, so the home screen has one hero and
  /// not two versions of one.
/// The date the week is counted from: the programme start when it is set,
/// otherwise the last-period date derived from the due date.
DateTime? _weekStartFor(AppState state) {
  final start = state.dateFlag('programme_start');
  if (start != null) return start;
  final due = state.dateFlag(kDueDateKey);
  return due == null ? null : lastPeriodFromDue(due);
}

/// The week's title without the "Week 22:" the numeral already says. The hero
/// was drawn for "23 the lungs practise breathing" beside a 23, and repeating the
/// number twice in one line is what made the label read as a heading.
String _heroTitle(String title) {
  final i = title.indexOf(':');
  if (i < 0 || i > 24) return title;
  return title.substring(i + 1).trim();
}

Widget _hero(BuildContext context, AppState state, DateTime startedOn) {
    final lang = state.lang;
    final now = DateTime.now();
    final week = ((now.difference(startedOn).inDays) ~/ 7 + 1)
        .clamp(1, spec.weeks.isEmpty ? 42 : spec.weeks.length);
    return HomeHero(
      week: week,
      startedOn: startedOn,
      copy: HomeHeroCopy(
        weekLabel: (week, from) => t('home_week_label', lang)
            .replaceAll('{week}', lat(week))
            .replaceAll('{from}', readableDate(from, lang)),
        artLabel: (week, title) => t('home_art_label', lang)
            .replaceAll('{week}', lat(week))
            .replaceAll('{title}', title),
        // The week's own title, not a label. It is the one place on this screen
        // that says what this week is about; "Your week" beside the numeral said
        // nothing the numeral had not already said.
        title: spec.weeks.isEmpty
            ? ''
            : _heroTitle(spec.weeks[(week - 1).clamp(0, spec.weeks.length - 1)].title(lang)),
        sentence: t('home_hero_sentence', lang),
        logToday: t('home_log_today', lang),
        kicks: t('home_kicks', lang),
        appointments: t('home_appointments', lang),
        allTools: t('home_all_tools', lang),
      ),
      onOpenWeek: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => ProgramPage(state: state)),
      ),
      onLog: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => LogPage(state: state)),
      ),
      onKicks: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => KicksPage(state: state)),
      ),
      onAppointments: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => AppointmentDatesPage(state: state)),
      ),
      onAllTools: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => CalculatorsIndexPage(state: state)),
      ),
    );
  }

class _WeekCard extends StatelessWidget {
  const _WeekCard({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final start = state.dateFlag('programme_start');
    final scheme = Theme.of(context).colorScheme;
    if (start == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(lang == 'ar' ? 'أي أسبوع أنت فيه؟' : 'Which week are you in?',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(
                lang == 'ar'
                    ? 'حددي تاريخ البداية ليعرض التطبيق خطوة اليوم بدل أن تعد الأسابيع بنفسك.'
                    : "Set the start date and the app shows today's step instead of asking you to count weeks.",
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton.tonal(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now().subtract(const Duration(days: 400)),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      await state.setDateFlag('programme_start', picked);
                    }
                  },
                  child: Text(t('pick_date', lang)),
                ),
              ),
            ],
          ),
        ),
      );
    }
    final days = DateTime.now().difference(start).inDays;
    final weekIndex = (days ~/ 7).clamp(0, spec.weeks.length - 1);
    final week = spec.weeks[weekIndex];
    var nextIndex = 0;
    for (var i = 0; i < week.steps.length; i++) {
      if (!state.isStepDone('w${weekIndex}s$i')) {
        nextIndex = i;
        break;
      }
    }
    var allDone = true;
    for (var i = 0; i < week.steps.length; i++) {
      if (!state.isStepDone('w${weekIndex}s$i')) allDone = false;
    }
    return Card(
      color: scheme.secondaryContainer.withValues(alpha: 0.4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${lang == 'ar' ? 'الأسبوع' : 'Week'} ${lat(weekIndex + 1)} · ${week.title(lang)}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                Flexible(
                  child: Pill('${lat(days + 1)} ${lang == 'ar' ? 'يوم' : 'days'}'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (allDone)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  lang == 'ar'
                      ? 'أنجزت خطوات هذا الأسبوع. الأسبوع القادم يبدأ وحده.'
                      : "This week's steps are done. The next week starts on its own.",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              )
            else
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: false,
                onChanged: (_) => state.toggleStep('w${weekIndex}s$nextIndex'),
                title: Text(week.steps[nextIndex].title(lang)),
                subtitle: Text(lang == 'ar' ? 'خطوة اليوم' : "Today's step"),
              ),
          ],
        ),
      ),
    );
  }
}

/// One of the home's two tools: an icon over its label, half a card wide.
///
/// The label is drawn at the size it has always been drawn at and is allowed to
/// wrap, because the alternative - shrinking the Arabic label until it fits one
/// line - is the same defect in a smaller font.
class _ToolTile extends StatelessWidget {
  const _ToolTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        // Top-aligned, not centred: the two tiles share a row, and an English
        // label that wraps to two lines next to one that does not would drop
        // the shorter label half a line out of step with its neighbour.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 30, color: theme.colorScheme.primary),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700, height: 1.25),
            ),
          ],
        ),
      ),
    );
  }
}
