import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../data/checklist.dart';

/// The appointments and tests, in the order they come, ticked off as they
/// happen.
///
/// The page opens with the caveat rather than closing with it: the weeks on
/// each line are the common schedule, local practice differs by country and by
/// hospital, and a list of appointments read as instructions is how someone
/// misses the one her own unit does differently.
class ChecklistPage extends StatefulWidget {
  const ChecklistPage({super.key, required this.state});

  final AppState state;

  @override
  State<ChecklistPage> createState() => _ChecklistPageState();
}

class _ChecklistPageState extends State<ChecklistPage> {
  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final done = prenatalChecklist.where((i) => widget.state.isChecked(i.id)).length;
    return Scaffold(
      appBar: AppBar(title: Text(t('checklist_title', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(t('checklist_note', lang),
                  style: Theme.of(context).textTheme.bodySmall),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  lang == 'ar'
                      ? '${lat(done)} من ${lat(prenatalChecklist.length)} ${t('completed', lang)}'
                      : '${lat(done)} / ${lat(prenatalChecklist.length)} ${t('completed', lang)}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Flexible(child: Pill(percentLabel(percentOf(done, prenatalChecklist.length)))),
            ],
          ),
          for (final trimester in Trimester.values) ...[
            const SizedBox(height: 16),
            SectionLabel(switch (trimester) {
              Trimester.first => t('trimester_first', lang),
              Trimester.second => t('trimester_second', lang),
              Trimester.third => t('trimester_third', lang),
            }),
            Card(
              child: Column(
                children: [
                  for (final item in checkItemsFor(trimester))
                    CheckboxListTile(
                      value: widget.state.isChecked(item.id),
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(item.label(lang),
                          style: const TextStyle(fontSize: 15)),
                      // The line's own sentence, where it has one. It sits
                      // under the label rather than in a note at the top,
                      // because it belongs to this appointment and to no other.
                      subtitle: item.body(lang).isEmpty
                          ? null
                          : Text(item.body(lang),
                              style: Theme.of(context).textTheme.bodySmall),
                      onChanged: (_) async {
                        await widget.state.toggleCheck(item.id);
                        if (mounted) setState(() {});
                      },
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(spec.disclaimer(lang),
              style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
