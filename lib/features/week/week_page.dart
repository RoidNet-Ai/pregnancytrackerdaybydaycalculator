import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/illustrations.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

/// One week of the plan, on a page of its own.
///
/// The card on the home screen has room for the title, the illustration and the
/// next step, and that is all it should have: it is a glance, not a page. The
/// six fields the plan was written with live here, in the order they were
/// written, one under its own heading, in a single vertical scroll so there is
/// one thing to read at a time and nothing to swipe past or guess at.
///
/// The order is the brief's: the title, what is happening with the baby, what
/// she may feel, what her body is doing, the size, the tip, and then the steps
/// for the week as checkboxes. A week with no size and no steps (the three
/// dating weeks) says so in words rather than showing an empty list.
class WeekPage extends StatelessWidget {
  const WeekPage({super.key, required this.state, required this.index});

  final AppState state;
  final int index;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final ar = lang == 'ar';
    final theme = Theme.of(context);
    final week = spec.weeks[index];
    // Weeks 1 to 3 are the period, the days before ovulation, fertilisation.
    // They are in the plan because a person who has just missed a period is
    // looking for exactly that, and they have no size and no steps on purpose.
    final dating = week.phase == WeekPhase.pregnancy && week.weekNumber <= 3;

    Widget field(String heading, String text) {
      if (text.trim().isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionLabel(heading),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 0),
              child: Text(
                text,
                style: const TextStyle(fontSize: 18, height: 1.6),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          ar ? 'الأسبوع ${lat(week.weekNumber)}' : 'Week ${lat(week.weekNumber)}',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 0),
            child: Text(week.title(lang), style: theme.textTheme.headlineSmall),
          ),
          // Said once, at the top of the page, because every instruction below
          // it is England's: the appointments, the screening offers, the
          // vaccinations and the phone number she is told to call.
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 0),
            child: Text(
              t('guidance_england', lang),
              style: theme.textTheme.bodySmall,
            ),
          ),
          field(t('week_baby', lang), week.development(lang)),
          field(t('week_feel', lang), week.symptoms(lang)),
          field(t('week_body', lang), week.body(lang)),
          if (week.size(lang).isNotEmpty) ...[
            SectionLabel(t('week_size', lang)),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // The drawing grows with the week. It is not a picture of the
                // fruit in the sentence beside it, on purpose: a painted lemon
                // invites the reader to measure it, and the note under the
                // sentence says this is not a measurement.
                SizedBox(
                  width: 96,
                  height: 96,
                  child: CustomPaint(
                    painter: WeekGrowthPainter(
                      week: week.weekNumber,
                      primary: Theme.of(context).colorScheme.primary,
                      secondary: Theme.of(context).colorScheme.tertiary,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ar
                            ? 'بحجم ${week.size(lang)} تقريباً'
                            : 'About the size of ${week.size(lang)}',
                        style: const TextStyle(fontSize: 20, height: 1.45),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        t('size_illustration', lang),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          field(t('week_tip', lang), week.tip(lang)),
          if (week.steps.isNotEmpty) ...[
            SectionLabel(t('week_steps', lang)),
            for (var s = 0; s < week.steps.length; s++)
              CheckboxListTile(
                contentPadding: const EdgeInsetsDirectional.only(start: 4),
                controlAffinity: ListTileControlAffinity.leading,
                value: state.isStepDone('w${index}s$s'),
                onChanged: (_) => state.toggleStep('w${index}s$s'),
                title: Text(
                  week.steps[s].title(lang),
                  style: const TextStyle(fontSize: 17, height: 1.4),
                ),
              ),
          ] else if (dating)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 16, 4, 0),
              child: Text(
                t('week_no_steps', lang),
                style: const TextStyle(fontSize: 17, height: 1.6),
              ),
            ),
          // The card used to print the disclaimer under the fields it showed.
          // The fields live here now, so the line that says what they are comes
          // with them rather than staying behind on a screen that no longer
          // shows them.
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 24, 4, 0),
            child: Text(
              spec.disclaimer(lang),
              style: theme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
