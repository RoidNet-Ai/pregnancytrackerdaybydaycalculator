/// The baby's appointments and vaccinations, counted from the birth date, for
/// the country whose schedule the app carries.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import 'postpartum_models.dart';
import 'postpartum_strings.dart';
import 'pp_baby.dart';
import 'pp_birth.dart';
import 'pp_widgets.dart';
import '../../core/clock.dart';

/// The flag that remembers which country's schedule she chose. Nothing is
/// assumed: England is offered, not applied.
const String ppCountryKey = 'pp_country';

class PpBabyPage extends StatelessWidget {
  const PpBabyPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final birth = ppBirthDate(state);
    final country = state.flag(ppCountryKey) == 'other' ? PpCountry.other : PpCountry.england;
    final today = appNow();

    return Scaffold(
      appBar: AppBar(title: Text(pp('baby', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(pp('baby_note', lang),
              style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  )),
          SectionLabel(pp('country', lang)),
          Wrap(
            spacing: gapS,
            runSpacing: gapS,
            children: [
              for (final (value, label) in [
                ('england', pp('country_england', lang)),
                ('other', pp('country_other', lang)),
              ])
                ChoiceChip(
                  label: Text(label),
                  selected: (value == 'england') == (country == PpCountry.england),
                  onSelected: (_) => state.setFlag(ppCountryKey, value),
                ),
            ],
          ),
          const SizedBox(height: gapS),
          if (country == PpCountry.other)
            PpBox(child: Text(pp('schedule_not_carried', lang), style: theme.textTheme.bodyLarge))
          else ...[
            Text(
              '${pp('schedule_is', lang)} ${pp('country_england', lang)}',
              style: theme.textTheme.bodySmall,
            ),
            if (birth == null)
              Padding(
                padding: const EdgeInsets.only(top: gapM),
                child: PpNeedBirthDate(state: state),
              )
            else ...[
              SectionLabel(pp('appointments', lang)),
              for (final appointment in ppEnglandAppointments)
                _appointment(appointment, birth, today, lang, theme),
              SectionLabel(pp('vaccines', lang)),
              for (final vaccine in ppEnglandVaccines)
                _vaccine(vaccine, birth, today, lang, theme),
            ],
          ],
        ],
      ),
    );
  }

  Widget _appointment(PpAppointment appointment, DateTime birth, DateTime today, String lang, ThemeData theme) {
    final when = ppWhenFor(appointment, birth, today);
    final from = readableDate(appointment.opensOn(birth), lang);
    final to = readableDate(appointment.closesOn(birth), lang);
    return PpBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(appointment.label(lang),
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              ),
              Pill(_whenLabel(when, lang),
                  tone: when == PpWhen.now ? theme.colorScheme.error : null),
            ],
          ),
          const SizedBox(height: gapS),
          Text(
            from == to ? '${pp('due_on', lang)} $from' : '${pp('opens_on', lang)} $from ${pp('closes_on', lang)} $to',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 2),
          Text(appointment.note(lang), style: theme.textTheme.bodyMedium),
          const SizedBox(height: gapS),
          PpSourceLine(source: appointment.source, checked: appointment.checked(lang), lang: lang),
        ],
      ),
    );
  }

  Widget _vaccine(PpVaccine vaccine, DateTime birth, DateTime today, String lang, ThemeData theme) {
    final when = ppWhenForVaccine(vaccine, birth, today);
    return PpBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(vaccine.label(lang),
                    style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
              ),
              Pill(_whenLabel(when, lang)),
            ],
          ),
          const SizedBox(height: gapS),
          Text('${pp('due_on', lang)} ${readableDate(vaccine.dueOn(birth), lang)}',
              style: theme.textTheme.bodyMedium),
          const SizedBox(height: gapS),
          PpSourceLine(source: vaccine.source, checked: vaccine.checked(lang), lang: lang),
        ],
      ),
    );
  }

  String _whenLabel(PpWhen when, String lang) {
    switch (when) {
      case PpWhen.passed:
        return pp('past', lang);
      case PpWhen.now:
        return pp('now_due', lang);
      case PpWhen.coming:
        return pp('coming', lang);
    }
  }
}
