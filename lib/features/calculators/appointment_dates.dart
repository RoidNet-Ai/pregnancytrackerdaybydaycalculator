import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../data/checklist.dart';
import '../signature/gestation.dart';
import 'calc_common.dart';
import 'due_date_calculator.dart';
import 'gestation_math.dart';
import '../../core/art/figures.dart';
import '../../core/art/motion.dart';
import '../../core/clock.dart';

/// The route constant the landing screen wires.
const String appointmentDatesRoute = '/calculators/appointments';

/// One item of the appointments list, with the weeks it falls in.
///
/// The weeks are the ones the app's own list already writes into each line, so
/// the two screens say the same thing. A null week means the line carries no
/// week - the first blood tests and the group B strep question are two - and
/// this screen says so rather than inventing a date for them.
class ScheduleEntry {
  const ScheduleEntry({required this.id, this.startWeek, this.endWeek});

  final String id;
  final int? startWeek;
  final int? endWeek;
}

/// The weeks of lib/data/checklist.dart, in that list's order.
///
/// A test reads the numbers out of the checklist's own English lines and
/// compares them with this table, so an edit to one without the other fails
/// instead of shipping. Where this app's list and the NHS page disagree, the
/// list is what this screen follows: the app must not hold two schedules.
const List<ScheduleEntry> antenatalSchedule = [
  ScheduleEntry(id: 'booking', startWeek: 10, endWeek: 10),
  ScheduleEntry(id: 'earlyLabs'),
  ScheduleEntry(id: 'datingScan', startWeek: 11, endWeek: 14),
  ScheduleEntry(id: 'ntScan', startWeek: 11, endWeek: 14),
  ScheduleEntry(id: 'visit16', startWeek: 16, endWeek: 16),
  ScheduleEntry(id: 'tdap', startWeek: 16, endWeek: 32),
  ScheduleEntry(id: 'anatomyScan', startWeek: 18, endWeek: 20),
  ScheduleEntry(id: 'glucose', startWeek: 24, endWeek: 28),
  ScheduleEntry(id: 'visit25', startWeek: 25, endWeek: 25),
  ScheduleEntry(id: 'rhogam', startWeek: 28, endWeek: 28),
  ScheduleEntry(id: 'visit28', startWeek: 28, endWeek: 28),
  // From 28 weeks and at any point up to labour, so the window opens at 28
  // and the calculator does not close it.
  ScheduleEntry(id: 'rsv', startWeek: 28),
  ScheduleEntry(id: 'visit31', startWeek: 31, endWeek: 31),
  ScheduleEntry(id: 'gbs'),
  ScheduleEntry(id: 'visit34', startWeek: 34, endWeek: 34),
  ScheduleEntry(id: 'visit36', startWeek: 36, endWeek: 36),
  ScheduleEntry(id: 'birthplan', startWeek: 36, endWeek: 36),
  ScheduleEntry(id: 'visit38', startWeek: 38, endWeek: 38),
  ScheduleEntry(id: 'visit40', startWeek: 40, endWeek: 40),
  ScheduleEntry(id: 'visit41', startWeek: 41, endWeek: 41),
  ScheduleEntry(id: 'kickcounts', startWeek: 28, endWeek: 28),
];

/// One appointment with its dates worked out.
class DatedAppointment {
  const DatedAppointment({
    required this.item,
    required this.schedule,
    this.first,
    this.last,
  });

  final CheckItem item;
  final ScheduleEntry schedule;

  /// The first day of the first week it falls in, or null when the list gives
  /// no week.
  final DateTime? first;

  /// The last day of the last week it falls in.
  final DateTime? last;

  bool get dated => first != null;
}

/// The appointments of the list, dated from [dueDate].
///
/// Week 1 starts on the first day of the last period, which is the due date
/// less 280 days, so every date here is the same arithmetic the week pages use.
List<DatedAppointment> datedAppointments(DateTime dueDate) {
  final out = <DatedAppointment>[];
  for (final entry in antenatalSchedule) {
    final item = checkItemFor(entry.id);
    if (item == null) continue;
    final startWeek = entry.startWeek;
    final endWeek = entry.endWeek;
    out.add(DatedAppointment(
      item: item,
      schedule: entry,
      first: startWeek == null ? null : weekStartDate(dueDate, startWeek),
      // Every week keeps its own seven days, including the last one. Clamping
      // week 41 to the due date used to collapse its window to a single day
      // that week 40 already covered, so the list promised a visit at 41 weeks
      // and the page could never mention it.
      last: endWeek == null
          ? null
          : weekStartDate(dueDate, endWeek).add(const Duration(days: 6)),
    ));
  }
  return out;
}

/// The line of the app's appointments list with this id.
CheckItem? checkItemFor(String id) {
  for (final item in prenatalChecklist) {
    if (item.id == id) return item;
  }
  return null;
}

/// Where today sits against an appointment's window.
///
/// "Next" and "open now" are different facts, and the page used to print the
/// first for both: the whooping cough vaccine, 16 to 32 weeks, was labelled
/// "next" to a woman at week 21 who was already inside it.
///
/// The last day is its own answer rather than a shade of "open", because it is
/// the only day on which the sentence has to change: "you are inside the weeks"
/// asks her to compare a date with her own calendar, and on the last day the
/// app knows the answer. A woman reading it that morning should not have to
/// work out that today is the day.
enum WindowState {
  /// The window has not opened yet.
  before,

  /// Today is inside the window, and there is at least one day after it.
  open,

  /// Today is the last day it can be had.
  lastDay,

  /// The window is behind her.
  past,
}

WindowState windowState(DatedAppointment appointment, DateTime today) {
  final day = DateTime(today.year, today.month, today.day);
  final last = appointment.last;
  if (last == null || last.isBefore(day)) return WindowState.past;
  final first = appointment.first;
  if (first != null && first.isAfter(day)) return WindowState.before;
  return last == day ? WindowState.lastDay : WindowState.open;
}

/// The appointment on the list that is next from [today], or null when they are
/// all behind.
DatedAppointment? nextAppointment(
  List<DatedAppointment> appointments,
  DateTime today,
) {
  final day = DateTime(today.year, today.month, today.day);
  for (final appointment in appointments) {
    final last = appointment.last;
    if (last == null) continue;
    if (!last.isBefore(day)) return appointment;
  }
  return null;
}

/// Every appointment in this app's own list, on the person's own dates.
class AppointmentDatesPage extends StatelessWidget {
  const AppointmentDatesPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final due = state.dateFlag(kDueDateKey);

    if (due == null) {
      return CalcScaffold(
        title: ct('calc_appointments_title', lang),
        children: [
        // Drawn, and it moves: the thing this screen is about.
        SizedBox(
          height: 124,
          child: DrawnArt(
            period: const Duration(seconds: 20),
            build: (t) => AppointmentFigure(
              t: t,
              primary: theme.colorScheme.primary,
              feel: theme.colorScheme.secondary,
              surface: theme.colorScheme.surface,
            ),
          ),
        ),
        const SizedBox(height: gapM),

          CalcCard(
            title: ct('ap_no_due', lang),
            children: [
              Text(ct('ap_no_due_body', lang),
                  style: theme.textTheme.bodyMedium),
              FilledButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => DueDateCalculatorPage(state: state),
                  ),
                ),
                child: Text(ct('age_open_due', lang)),
              ),
            ],
          ),
        ],
      );
    }

    final appointments = datedAppointments(due);
    final today = appNow();
    final next = nextAppointment(appointments, today);
    final where = next == null ? WindowState.past : windowState(next, today);
    final dueNow = where == WindowState.open || where == WindowState.lastDay;

    return CalcScaffold(
      title: ct('calc_appointments_title', lang),
      children: [
        // Drawn, and it moves. The page it was first put on was the one with no
        // due date yet, which is the page almost nobody sees; the clock belongs
        // here, above the dates it is counting down to.
        SizedBox(
          height: 124,
          child: DrawnArt(
            period: const Duration(seconds: 20),
            build: (t) => AppointmentFigure(
              t: t,
              primary: theme.colorScheme.primary,
              feel: theme.colorScheme.secondary,
              surface: theme.colorScheme.surface,
            ),
          ),
        ),
        const SizedBox(height: gapM),
        if (next != null)
          CalcCard(
            // The heading is the fact, not a label that happens to sit above
            // one: "due now" when she is inside the window, "next" when the
            // window has not opened yet.
            title: ct(dueNow ? 'ap_due_now' : 'ap_next', lang),
            children: [
              CalcFact(
                label: next.item.label(lang),
                value: _dates(next, lang),
                tone: theme.colorScheme.primary,
                valueStyle: theme.textTheme.titleMedium,
              ),
              if (dueNow) ...[
                const SizedBox(height: gapS),
                Text(
                    ct(where == WindowState.lastDay
                        ? 'ap_due_last_day_note'
                        : 'ap_due_now_note',
                        lang),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    )),
              ],
            ],
          ),
        if (next != null) const SizedBox(height: gapM),
        CalcCard(
          title: ct('ap_title', lang),
          children: [
            for (final appointment in appointments)
              _row(appointment, lang, theme),
            Text(
              ct('ap_week_start_note', lang),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: gapM),
        CalcCard(
          children: [
            Text(ct('ap_list_note', lang), style: theme.textTheme.bodyMedium),
            Text(ct('ap_where_bodies', lang), style: theme.textTheme.bodyMedium),
            CalcSourceLine(source: niceSource, lang: lang),
            CalcSourceLine(source: appointmentsSource, lang: lang),
          ],
        ),
      ],
    );
  }

  Widget _row(DatedAppointment appointment, String lang, ThemeData theme) {
    final item = appointment.item;
    // The line from the appointments list already names its weeks ("weeks 6 to
    // 10"), so printing them again under it would be the same fact twice.
    return Padding(
      padding: const EdgeInsets.only(bottom: gapS),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.label(lang),
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (item.body(lang).isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(item.body(lang),
                  style: theme.textTheme.bodySmall),
            ),
          Text(
            _dates(appointment, lang),
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  String _dates(DatedAppointment appointment, String lang) {
    final first = appointment.first;
    if (first == null) return ct('ap_no_week', lang);
    final last = appointment.last;
    if (last == null || last == first) return readableDate(first, lang);
    return lang == 'ar'
        ? '${readableDate(first, lang)} إلى ${readableDate(last, lang)}'
        : '${readableDate(first, lang)} to ${readableDate(last, lang)}';
  }
}
