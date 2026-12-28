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
import 'all_tools_page.dart';
import '../../spec.dart';
import '../calculators/appointment_dates.dart';
import '../calculators/calculators_index.dart';
import '../kicks/kicks_page.dart';
import '../log/log_page.dart';
import '../program/program_page.dart';
import '../settings/settings_page.dart';
import '../signature/gestation.dart';
import '../signature/signature_section.dart';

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
      // Everything that is not the week, the sentence or the drawing is one
      // tap in from here, not stacked under it.
      onAllTools: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => AllToolsPage(state: state)),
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
