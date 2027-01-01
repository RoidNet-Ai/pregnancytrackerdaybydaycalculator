/// The forty days: the list, and one day on its own page.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import 'postpartum_models.dart';
import 'postpartum_strings.dart';
import 'pp_birth.dart';
import 'pp_days.dart';
import 'pp_widgets.dart';
import '../../core/clock.dart';

class PpDaysPage extends StatelessWidget {
  const PpDaysPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final birth = ppBirthDate(state);
    final today = birth == null ? null : ppDayNumber(birthDate: birth, now: appNow());
    return Scaffold(
      appBar: AppBar(title: Text(pp('first_forty', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(pp('first_forty_note', lang),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  )),
          if (birth == null)
            Padding(
              padding: const EdgeInsets.only(top: gapM),
              child: PpNeedBirthDate(state: state),
            ),
          const SizedBox(height: gapM),
          for (final day in ppDays)
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PpDayPage(state: state, day: day.day),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(18, 14, 12, 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '${pp('day_n_of_40', lang)} ${lat(day.day)}',
                                  style: const TextStyle(fontWeight: FontWeight.w700),
                                ),
                                if (today == day.day) ...[
                                  const SizedBox(width: 8),
                                  Pill(pp('today_in_forty', lang)),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(day.body(lang),
                                style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class PpDayPage extends StatelessWidget {
  const PpDayPage({super.key, required this.state, required this.day});

  final AppState state;
  final int day;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final entry = ppDayEntry(day);
    if (entry == null) {
      return Scaffold(
        appBar: AppBar(title: Text('${pp('day_n_of_40', lang)} ${lat(day)}')),
        body: Center(child: Text(pp('no_feeds', lang))),
      );
    }
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('${pp('day_n_of_40', lang)} ${lat(day)}'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(pp('england_note', lang), style: theme.textTheme.bodySmall),
          const SizedBox(height: gapM),
          TintBlock(
            label: pp('your_body', lang),
            accent: scheme.tertiary,
            child: ShortText(text: entry.body(lang), lang: lang),
          ),
          TintBlock(
            label: pp('normal', lang),
            accent: scheme.primary,
            child: Text(entry.normal(lang), style: theme.textTheme.bodyLarge),
          ),
          TintBlock(
            label: pp('not_normal', lang),
            accent: scheme.error,
            tint: scheme.error.withValues(alpha: 0.06),
            mark: true,
            child: Text(entry.watch(lang), style: theme.textTheme.bodyLarge),
          ),
          TintBlock(
            label: pp('one_thing', lang),
            accent: scheme.secondary,
            child: Text(entry.todo(lang), style: theme.textTheme.bodyLarge),
          ),
          const SizedBox(height: gapS),
          PpSourceLine(source: entry.source, checked: entry.checked(lang), lang: lang),
        ],
      ),
    );
  }
}
