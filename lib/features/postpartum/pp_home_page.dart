/// The door to the postpartum half: where she is in the forty days, and the
/// eight things she reaches for.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../signature/gestation.dart';
import 'postpartum_models.dart';
import 'postpartum_strings.dart';
import 'pp_birth.dart';
import 'pp_days.dart';
import 'pp_routes.dart';
import 'pp_widgets.dart';
import '../../core/art/figures.dart';
import '../../core/art/motion.dart';
import '../../core/clock.dart';

class PpHomePage extends StatelessWidget {
  const PpHomePage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final birth = ppBirthDate(state);
    final now = appNow();
    final days = birth == null ? null : daysSinceBirth(birthDate: birth, now: now);
    final dayNumber = birth == null ? null : ppDayNumber(birthDate: birth, now: now);

    return Scaffold(
      appBar: AppBar(title: Text(pp('title', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          // The baby is here now: a cot, drawn, with the blanket rising and
          // falling. It is the first thing on the page because the page is
          // about the twelve weeks after a birth and not about a pregnancy.
          SizedBox(
            height: 170,
            child: DrawnArt(
              period: const Duration(seconds: 11),
              build: (t) => CotFigure(
                t: t,
                primary: theme.colorScheme.primary,
                feel: theme.colorScheme.secondary,
                surface: theme.colorScheme.surface,
              ),
            ),
          ),
          const SizedBox(height: gapM),
          Text(
            pp('hub_note', lang),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (birth == null)
            Padding(
              padding: const EdgeInsets.only(top: gapM),
              child: PpNeedBirthDate(state: state),
            )
          else ...[
            const SizedBox(height: gapM),
            _where(dayNumber!, days!, lang, theme, context),
          ],
          // No section label here: the first row of the card is the same three
          // words six pixels lower, and a page that says its title twice reads
          // as a mistake rather than as a heading.
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                _tile(context, Icons.calendar_view_day_outlined, pp('first_forty', lang),
                    pp('first_forty_note', lang), PpRoutes.days),
                const Divider(height: 1),
                _tile(context, Icons.healing_outlined, pp('recovery', lang),
                    pp('recovery_note', lang), PpRoutes.recovery),
                const Divider(height: 1),
                _tile(context, Icons.local_drink_outlined, pp('feeding', lang),
                    pp('feeding_note', lang), PpRoutes.feeding),
                const Divider(height: 1),
                _tile(context, Icons.water_drop_outlined, pp('milk', lang),
                    pp('milk_note', lang), PpRoutes.milk),
                const Divider(height: 1),
                _tile(context, Icons.self_improvement_outlined, pp('mood', lang),
                    pp('mood_note', lang), PpRoutes.mood),
                const Divider(height: 1),
                _tile(context, Icons.child_care_outlined, pp('baby', lang),
                    pp('baby_note', lang), PpRoutes.baby),
                const Divider(height: 1),
                _tile(context, Icons.bedtime_outlined, pp('baby_sleep', lang),
                    pp('baby_sleep_note', lang), PpRoutes.sleep),
              ],
            ),
          ),
          // The danger page is not in the list. It sits on its own, in the one
          // colour the app uses for a warning, because a page that saves a life
          // must not be the sixth row of a menu.
          Padding(
            padding: const EdgeInsets.only(top: gapM),
            child: Card(
              color: theme.colorScheme.error.withValues(alpha: 0.06),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Navigator.of(context).pushNamed(PpRoutes.danger),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 14, 16),
                  child: Row(
                    children: [
                      Icon(Icons.health_and_safety_outlined,
                          color: theme.colorScheme.error),
                      const SizedBox(width: gapS),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pp('danger', lang),
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.error,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(pp('danger_note', lang),
                                style: theme.textTheme.bodySmall),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right, color: theme.colorScheme.error),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: gapM),
          Text(pp('england_note', lang), style: theme.textTheme.bodySmall),
          const SizedBox(height: gapS),
          Text(pp('disclaimer', lang), style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _where(int dayNumber, int days, String lang, ThemeData theme, BuildContext context) {
    final week = ppWeekNumber(days);
    final entry = ppDayEntry(dayNumber.clamp(1, 40));
    final ahead = dayNumber < 1;
    final past = dayNumber > 40;
    return PpBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            pp('birth_date_is', lang),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            readableDate(state.dateFlag(kBirthDateKey)!, lang),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: gapS),
          if (ahead)
            Text(pp('before_birth', lang), style: theme.textTheme.bodyLarge)
          else ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${pp('day_n_of_40', lang)} ${lat(dayNumber.clamp(1, 40))}',
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                Pill(pp('week_after_birth', lang).replaceAll('{n}', lat(week))),
              ],
            ),
            const SizedBox(height: 4),
            if (past)
              Text(pp('past_forty', lang), style: theme.textTheme.bodyMedium)
            else if (entry != null)
              Text(entry.body(lang), style: theme.textTheme.bodyMedium),
            const SizedBox(height: gapS),
            if (!past)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton.tonal(
                  onPressed: () => Navigator.of(context).pushNamed(PpRoutes.days),
                  child: Text(pp('today_in_forty', lang)),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, IconData icon, String title, String note, String route) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(note, style: theme.textTheme.bodySmall),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).pushNamed(route),
    );
  }
}
