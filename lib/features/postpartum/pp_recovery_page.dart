/// Recovery: the cards that hold for any birth, and the ones that depend on
/// the kind of birth she had.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import 'postpartum_models.dart';
import 'postpartum_strings.dart';
import 'pp_recovery.dart';
import 'pp_widgets.dart';

/// The flag that remembers which birth she had. It is a stored answer, not a
/// default: until she chooses, every card is shown.
const String ppBirthKindKey = 'pp_birth_kind';

class PpRecoveryPage extends StatelessWidget {
  const PpRecoveryPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final stored = state.flag(ppBirthKindKey);
    final kind = switch (stored) {
      'vaginal' => PpBirthKind.vaginal,
      'caesarean' => PpBirthKind.caesarean,
      _ => null,
    };
    final cards = ppRecoveryFor(kind);
    return Scaffold(
      appBar: AppBar(title: Text(pp('recovery', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(pp('recovery_note', lang),
              style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  )),
          SectionLabel(pp('birth_kind', lang)),
          Text(pp('birth_kind_note', lang), style: theme.textTheme.bodySmall),
          const SizedBox(height: gapS),
          Wrap(
            spacing: gapS,
            runSpacing: gapS,
            children: [
              for (final (value, label) in [
                ('vaginal', pp('birth_vaginal', lang)),
                ('caesarean', pp('birth_caesarean', lang)),
              ])
                ChoiceChip(
                  label: Text(label),
                  selected: stored == value,
                  onSelected: (on) =>
                      state.setFlag(ppBirthKindKey, on ? value : ''),
                ),
            ],
          ),
          const SizedBox(height: gapM),
          for (final card in cards) PpCardView(card: card, lang: lang),
        ],
      ),
    );
  }
}
