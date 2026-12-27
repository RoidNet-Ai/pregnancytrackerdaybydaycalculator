/// Sleep and feeding, week by week, brief.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import 'postpartum_strings.dart';
import 'pp_sleep.dart';
import 'pp_widgets.dart';

class PpSleepPage extends StatelessWidget {
  const PpSleepPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(pp('baby_sleep', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(pp('not_a_plan', lang), style: theme.textTheme.bodyMedium),
          for (final week in ppSleepWeeks) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(0, gapL, 0, gapS),
              child: Text(
                '${pp('week_n', lang)} ${lat(week.week)}',
                style: theme.textTheme.titleMedium,
              ),
            ),
            PpBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pp('sleep', lang),
                      style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          )),
                  Text(week.sleep(lang), style: theme.textTheme.bodyLarge),
                  const SizedBox(height: gapS),
                  Text(pp('feeding_word', lang),
                      style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          )),
                  Text(week.feed(lang), style: theme.textTheme.bodyLarge),
                  const SizedBox(height: gapS),
                  PpSourceLine(source: week.source, checked: week.checked(lang), lang: lang),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
