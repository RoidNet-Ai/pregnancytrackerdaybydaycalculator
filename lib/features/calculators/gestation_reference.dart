import 'package:material_ui/material_ui.dart';

import '../../core/l10n/arabic.dart';
import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../signature/gestation.dart';
import 'calc_common.dart';
import 'due_date_calculator.dart';
import 'gestation_math.dart';
import '../../core/clock.dart';

/// The route constant the landing screen wires.
const String gestationReferenceRoute = '/calculators/week-and-day';

/// The reference view of the same arithmetic the due date calculator uses.
///
/// It answers "where am I today" without asking for anything: the due date is
/// the app's own, so this screen is the one place a person can check the week,
/// the day, what is left and where the trimesters fall. The two screens share
/// one function, so they cannot be a day apart.
class GestationReferencePage extends StatelessWidget {
  const GestationReferencePage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final due = state.dateFlag(kDueDateKey);

    if (due == null) {
      return CalcScaffold(
        title: ct('calc_age_title', lang),
        children: [
          CalcCard(
            title: ct('age_no_due', lang),
            children: [
              Text(ct('age_no_due_body', lang),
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

    final now = appNow();
    final gestation = gestationAt(dueDate: due, now: now);
    final spans = trimesterSpans(due);
    final daysLeft = gestation.daysLeft;

    return CalcScaffold(
      title: ct('calc_age_title', lang),
      children: [
        CalcCard(
          title: ct('age_today_title', lang),
          children: [
            Text(
              gestation.label(lang),
              style: theme.textTheme.headlineSmall
                  ?.copyWith(color: theme.colorScheme.primary),
            ),
            CalcFact(
              label: ct('calc_trimester', lang),
              value: trimesterName(gestation.trimester, lang),
            ),
            CalcFact(
              label: ct('calc_due_label', lang),
              value: readableDate(due, lang),
              note: gestation.overdue ? ct('due_overdue', lang) : null,
            ),
          ],
        ),
        const SizedBox(height: gapM),
        CalcCard(
          title: daysLeft < 0 ? ct('age_past_title', lang) : ct('age_left_title', lang),
          children: [
            Text(
              countWithUnit(
                daysLeft.abs(),
                lang,
                one: 'يوم واحد',
                two: 'يومان',
                few: 'أيام',
                many: 'يوماً',
                singular: 'day',
                plural: 'days',
              ),
              style: theme.textTheme.headlineSmall
                  ?.copyWith(color: theme.colorScheme.primary),
            ),
          ],
        ),
        const SizedBox(height: gapM),
        CalcCard(
          title: ct('age_bounds_title', lang),
          children: [
            for (final span in spans) _span(span, gestation.trimester, lang, theme),
            Text(
              ct('age_note', lang),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            CalcSourceLine(source: trimesterSource, lang: lang),
          ],
        ),
      ],
    );
  }

  Widget _span(
    TrimesterSpan span,
    CalTrimester current,
    String lang,
    ThemeData theme,
  ) {
    final here = span.which == current;
    final range = switch (span.which) {
      CalTrimester.first => ct('age_first_range', lang),
      CalTrimester.second => ct('age_second_range', lang),
      CalTrimester.third => ct('age_third_range', lang),
    };
    final end = span.end;
    final dates = end == null
        ? lang == 'ar'
            ? 'من ${readableDate(span.start, lang)}'
            : 'from ${readableDate(span.start, lang)}'
        : lang == 'ar'
            ? '${readableDate(span.start, lang)} إلى ${readableDate(end, lang)}'
            : '${readableDate(span.start, lang)} to ${readableDate(end, lang)}';
    return Padding(
      padding: const EdgeInsets.only(bottom: gapS),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  trimesterName(span.which, lang),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: here ? theme.colorScheme.primary : null,
                  ),
                ),
              ),
              if (here) Pill(ct('age_now', lang)),
            ],
          ),
          Text(range, style: theme.textTheme.bodyMedium),
          Text(
            dates,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
