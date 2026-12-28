/// The page that has to work at three in the morning: what to do, and how fast.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/region/country.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import 'postpartum_strings.dart';
import 'pp_danger.dart';
import 'pp_widgets.dart';

class PpDangerPage extends StatelessWidget {
  const PpDangerPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    // The sentence that used to sit here said the numbers above were England's.
    // It is now the country's own notice: nothing for a reader in the UK, and
    // for everyone else her emergency number, from the table that has been
    // checked, or the neutral sentence when it has not.
    final notice = numbersNotice(lang, state.country);
    final alert = theme.colorScheme.error;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(pp('danger', lang)),
        foregroundColor: alert,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          Text(pp('danger_note', lang), style: theme.textTheme.bodyMedium),
          const SizedBox(height: gapS),
          // The two numbers, before the cards: a woman who is bleeding does not
          // need to read nine cards to find the telephone.
          PpBox(
            onWhite: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pp('call_999', lang), style: theme.textTheme.bodyLarge),
                const SizedBox(height: gapS),
                Text(pp('call_111', lang), style: theme.textTheme.bodyLarge),
                const SizedBox(height: gapS),
                Text(pp('call_samaritans', lang), style: theme.textTheme.bodyLarge),
                const SizedBox(height: gapS),
                if (notice != null)
                  Text(notice, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          for (final card in ppDangerCards) PpCardView(card: card, lang: lang, onWhite: true),
        ],
      ),
    );
  }
}
