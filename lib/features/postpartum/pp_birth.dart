/// The one input this half of the app cannot invent: the date of the birth.
///
/// The due date belongs to the pregnancy half and the birth date to this one,
/// and they are two different dates: a baby born at 38 weeks has a due date
/// that never happened. When the birth date is missing the screens say so and
/// ask for it, rather than counting from today and calling the answer day one.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../signature/gestation.dart';
import 'postpartum_strings.dart';
import 'pp_widgets.dart';
import '../../core/clock.dart';

/// The birth date if it is set, or null.
DateTime? ppBirthDate(AppState state) => state.dateFlag(kBirthDateKey);

/// Opens the picker and stores the date under the key the rest of the app
/// already reads.
Future<void> ppPickBirthDate(BuildContext context, AppState state) async {
  final now = appNow();
  final picked = await showDatePicker(
    context: context,
    initialDate: state.dateFlag(kBirthDateKey) ?? now,
    firstDate: DateTime(now.year - 2),
    lastDate: now,
  );
  if (picked != null) {
    await state.setDateFlag(kBirthDateKey, picked);
  }
}

/// The card a screen shows when there is no birth date yet.
class PpNeedBirthDate extends StatelessWidget {
  const PpNeedBirthDate({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    return PpBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            pp('set_birth_date', lang),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: gapS),
          Text(pp('need_birth_date', lang), style: theme.textTheme.bodyLarge),
          const SizedBox(height: gapM),
          FilledButton(
            onPressed: () => ppPickBirthDate(context, state),
            child: Text(pp('set_birth_date', lang)),
          ),
        ],
      ),
    );
  }
}
