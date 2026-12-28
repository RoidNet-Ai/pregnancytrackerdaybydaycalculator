/// Is the milk enough? Three answers: what can be counted, what cannot, and
/// what only a person can settle.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/widgets/widgets.dart';
import 'postpartum_strings.dart';
import 'pp_milk.dart';
import 'pp_widgets.dart';

class PpMilkPage extends StatelessWidget {
  const PpMilkPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(pp('milk', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(pp('milk_note', lang),
              style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  )),
          SectionLabel(pp('milk_measured', lang)),
          for (final card in ppMilkCountable) PpCardView(card: card, lang: lang),
          SectionLabel(pp('milk_not_measured', lang)),
          for (final card in ppMilkNotCountable) PpCardView(card: card, lang: lang),
          SectionLabel(pp('milk_cannot_tell', lang)),
          for (final card in ppMilkCannotTell) PpCardView(card: card, lang: lang),
        ],
      ),
    );
  }
}
