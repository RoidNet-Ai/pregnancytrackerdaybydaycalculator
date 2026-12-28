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
import '../calculators/appointment_dates.dart';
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
          // One line and one action. This was a card with a heading and three
          // lines of body text - the second-largest block on a paying user's
          // home screen, telling her the screen was fake. The explanation lives
          // on the log page now, which is where the sample entries are shown as
          // if they were hers.
          if (state.showExample) ...[
            const SizedBox(height: 2),
            // One line, one tap, no card: "Sample entries · Clear them". A row
            // of two widgets blew up at 200% text, and a note is not worth a
            // layout that can do that.
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: InkWell(
                onTap: state.dismissExample,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  child: Text(
                    '${t('example_one_line', lang)}. ${t('example_one_line_action', lang)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ),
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
    // The drawing gives up height before anything else does, and only on the
    // phones that need it. At 320x568 the page measured 45 dp taller than the
    // screen with a 180 dp drawing; on a 640-tall phone the same page fits with
    // room to spare, so the picture is not shrunk where it does not have to be.
    // The safety door and the type size are not touched: the door is the one
    // thing on this screen that must not move for a layout. Measured, not
    // guessed - test/home_fold_test.dart prints content against viewport, and
    // the bottom of the door by name, for both phones.
    final shortScreen = MediaQuery.sizeOf(context).height < 640;
    return HomeHero(
      week: week,
      startedOn: startedOn,
      drawingHeight: shortScreen ? 130 : 180,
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
        callLine: t('home_call_line', lang),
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
      onCall: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => _RedFlagPage(lang: lang)),
      ),
    );
  }

