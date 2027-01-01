import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../signature/gestation.dart';
import 'calc_common.dart';
import 'gestation_math.dart';
import '../../core/art/figures.dart';
import '../../core/art/motion.dart';
import '../../core/clock.dart';

/// The route constant the landing screen wires. The calculators add no route to
/// lib/app.dart: the lane that owns the landing page does that in one commit of
/// its own, so this file and that one never edit the same line.
const String dueDateCalculatorRoute = '/calculators/due-date';

/// The three things a person can know, and the date each one implies.
enum DueDateInput { lastPeriod, conception, knownDueDate }

/// The due date that follows from what she entered.
///
/// One entry point for the three inputs, so the screen, the tests and the saved
/// date all go through the same call. The arithmetic is the app's own: the
/// 280-day rule in gestation.dart, which is what every other screen counts with.
DateTime dueDateFrom(
  DueDateInput input,
  DateTime date, {
  int cycleLength = 28,
}) {
  switch (input) {
    case DueDateInput.lastPeriod:
      return dueDateFromLastPeriod(date, cycleLength: cycleLength);
    case DueDateInput.conception:
      return dueDateFromConception(date);
    case DueDateInput.knownDueDate:
      return DateTime(date.year, date.month, date.day);
  }
}

/// The due date, from the period, from conception, or from a date she was
/// already given.
///
/// The date it works out is written into the app's own due date, so the week
/// pages, the home card and the appointments all move with it. A calculator that
/// answered a question the rest of the app then ignored would be a second answer
/// to the same question, which is the thing this app is built not to do.
class DueDateCalculatorPage extends StatefulWidget {
  const DueDateCalculatorPage({super.key, required this.state});

  final AppState state;

  @override
  State<DueDateCalculatorPage> createState() => _DueDateCalculatorPageState();
}

class _DueDateCalculatorPageState extends State<DueDateCalculatorPage> {
  DateTime? _due;
  int _cycle = 28;

  @override
  void initState() {
    super.initState();
    _due = widget.state.dateFlag(kDueDateKey);
  }

  Future<void> _pick(DueDateInput input) async {
    final now = appNow();
    final known = input == DueDateInput.knownDueDate;
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: known
          ? (_due ?? now.add(const Duration(days: 200)))
          : now.subtract(Duration(days: input == DueDateInput.lastPeriod ? 60 : 100)),
      firstDate: known
          ? now.subtract(const Duration(days: 30))
          : now.subtract(const Duration(days: 300)),
      lastDate: known ? now.add(const Duration(days: 320)) : now,
    );
    if (picked == null || !mounted) return;
    final computed = dueDateFrom(input, picked, cycleLength: _cycle);
    await widget.state.setDateFlag(kDueDateKey, computed);
    if (!mounted) return;
    setState(() => _due = computed);
  }

  Future<void> _remove() async {
    final lang = widget.state.lang;
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(ct('due_remove_confirm', lang)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(t('cancel', lang)),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(ct('due_remove', lang)),
          ),
        ],
      ),
    );
    if (sure != true) return;
    await widget.state.clearFlag(kDueDateKey);
    if (!mounted) return;
    setState(() => _due = null);
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final theme = Theme.of(context);
    final due = _due;
    // One reading of the clock for the three numbers, so the week, the day and
    // the trimester are all the same moment.
    final gestation = due == null ? null : gestationAt(dueDate: due, now: appNow());

    return CalcScaffold(
      title: ct('calc_due_title', lang),
      children: [
        // The date, drawn: a page of a calendar with the day ringed and the sun
        // that will come up on it. The sun moves; the ring breathes.
        SizedBox(
          height: 170,
          child: DrawnArt(
            period: const Duration(seconds: 13),
            build: (t) => CalendarFigure(
              t: t,
              primary: theme.colorScheme.primary,
              feel: theme.colorScheme.secondary,
              surface: theme.colorScheme.surface,
              set: due != null,
              mirrored: lang == 'ar',
            ),
          ),
        ),
        const SizedBox(height: gapM),
        if (due == null)
          CalcCard(
            title: ct('due_none_title', lang),
            children: [
              Text(ct('due_none_body', lang),
                  style: theme.textTheme.bodyMedium),
            ],
          )
        else
          CalcCard(
            title: ct('due_result_title', lang),
            children: [
              CalcFact(
                value: readableDate(due, lang),
                tone: theme.colorScheme.primary,
              ),
              CalcFact(
                label: ct('due_today_title', lang),
                value: gestation!.label(lang),
                note: gestation.overdue ? ct('due_overdue', lang) : null,
              ),
              CalcFact(
                label: ct('calc_trimester', lang),
                value: trimesterName(gestation.trimester, lang),
              ),
              Text(
                ct('due_saved', lang),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: _remove,
                  child: Text(ct('due_remove', lang)),
                ),
              ),
            ],
          ),
        const SizedBox(height: gapM),
        CalcCard(
          title: ct('due_choose', lang),
          children: [
            FilledButton(
              onPressed: () => _pick(DueDateInput.lastPeriod),
              child: Text(ct('due_from_period', lang)),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    ct('due_cycle', lang),
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                DropdownButton<int>(
                  value: _cycle,
                  items: [
                    for (var day = 20; day <= 45; day++)
                      DropdownMenuItem(
                        value: day,
                        child: Text('${lat(day)} ${ct('due_cycle_days', lang)}'),
                      ),
                  ],
                  onChanged: (value) =>
                      setState(() => _cycle = value ?? 28),
                ),
              ],
            ),
            Text(
              ct('due_cycle_note', lang),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _pick(DueDateInput.conception),
                child: Text(ct('due_from_conception', lang)),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _pick(DueDateInput.knownDueDate),
                child: Text(ct('due_known', lang)),
              ),
            ),
          ],
        ),
        const SizedBox(height: gapM),
        CalcCard(
          title: ct('due_rule_title', lang),
          children: [
            Text(ct('due_rule_body', lang), style: theme.textTheme.bodyMedium),
            Text(
              ct('due_rule_cycle', lang),
              style: theme.textTheme.bodySmall,
            ),
            Text(
              ct('due_rule_normal', lang),
              style: theme.textTheme.bodySmall,
            ),
            CalcSourceLine(source: dueDateSource, lang: lang),
          ],
        ),
      ],
    );
  }
}
