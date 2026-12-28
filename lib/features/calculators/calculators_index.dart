import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import 'appointment_dates.dart';
import 'calc_common.dart';
import 'contraction_timer.dart';
import 'due_date_calculator.dart';
import 'gestation_reference.dart';
import 'weight_gain_calculator.dart';

/// The route constant the landing screen wires. One route reaches all five
/// calculators, so the landing lane adds one line rather than five.
const String calculatorsIndexRoute = '/calculators';

/// The five calculators, in the order a person meets them.
///
/// The due date comes first because it is the way in: everything else on this
/// list either reads that date or stands on its own. This page is a list, not a
/// set of cards - five tools are five rows, and five cards on one screen is the
/// density the app was cleared of.
class CalculatorsIndexPage extends StatelessWidget {
  const CalculatorsIndexPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final theme = Theme.of(context);
    final entries = <(String, String, IconData, Widget Function())>[
      (
        ct('calc_due_title', lang),
        ct('calc_due_tile', lang),
        Icons.event_outlined,
        () => DueDateCalculatorPage(state: state),
      ),
      (
        ct('calc_age_title', lang),
        ct('calc_age_tile', lang),
        Icons.timeline_outlined,
        () => GestationReferencePage(state: state),
      ),
      (
        ct('calc_weight_title', lang),
        ct('calc_weight_tile', lang),
        Icons.monitor_weight_outlined,
        () => WeightGainCalculatorPage(state: state),
      ),
      (
        ct('calc_contraction_title', lang),
        ct('calc_contraction_tile', lang),
        Icons.timer_outlined,
        () => ContractionTimerPage(state: state),
      ),
      (
        ct('calc_appointments_title', lang),
        ct('calc_appointments_tile', lang),
        Icons.fact_check_outlined,
        () => AppointmentDatesPage(state: state),
      ),
    ];

    return CalcScaffold(
      title: ct('calc_index_title', lang),
      children: [
        Text(
          ct('calc_index_note', lang),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        Card(
          child: Column(
            children: [
              for (var i = 0; i < entries.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                ListTile(
                  leading: Icon(entries[i].$3),
                  title: Text(entries[i].$1),
                  subtitle: Text(entries[i].$2),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => entries[i].$4()),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
