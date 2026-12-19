import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';
import 'gestation.dart';

/// Where the person is, from the one date the app needs.
///
/// A pregnancy app that asks the person to count weeks is not doing its job, so
/// the due date is entered once and every screen reads [weeksPregnant]. Past
/// the due date the card stops pretending and says how many days over, with the
/// line that matters: call your midwife.
class SignatureSection extends StatefulWidget {
  const SignatureSection({super.key, required this.state});

  final AppState state;

  @override
  State<SignatureSection> createState() => _SignatureSectionState();
}

class _SignatureSectionState extends State<SignatureSection> {
  static const _dueKey = 'due_date';

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 200)),
      firstDate: now.subtract(const Duration(days: 30)),
      lastDate: now.add(const Duration(days: 320)),
    );
    if (picked != null) {
      await widget.state.setDateFlag(_dueKey, picked);
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final lang = state.lang;
    final ar = lang == 'ar';
    final scheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final due = state.dateFlag(_dueKey);

    if (due == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ar ? 'متى موعد الولادة؟' : 'When is your due date?',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            ar
                ? 'أدخلي الموعد مرة واحدة، وسيحسب التطبيق أسبوعك وأيامك المتبقية ويفتح لك محتوى هذا الأسبوع بدل أن تعدي بنفسك.'
                : 'Enter it once and the app works out your week, the days left, and this week\'s content, instead of leaving you to count.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton.tonal(
              onPressed: _pickDueDate,
              child: Text(ar ? 'اختاري الموعد' : 'Set the date'),
            ),
          ),
        ],
      );
    }

    final weeks = weeksPregnant(dueDate: due, now: now);
    final days = daysToDue(dueDate: due, now: now);
    final planWeek = planWeekFor(weeks);
    final weekEntry = _weekEntry(planWeek);
    final overdue = days < 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                overdue
                    ? (ar
                        ? 'تجاوزتِ موعد الولادة بـ ${lat(-days)} يوماً'
                        : 'You are ${lat(-days)} days past your due date')
                    : (ar
                        ? 'أنتِ في الأسبوع ${lat(weeks)}'
                        : 'You are in week ${lat(weeks)}'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Pill(
              overdue
                  ? (ar ? 'الموعد فات' : 'past due')
                  : (ar
                      ? '${lat(days)} يوماً متبقياً'
                      : '${lat(days)} days to go'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (weeks / 40).clamp(0.0, 1.0),
            minHeight: 10,
            backgroundColor: scheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(ar ? 'البداية' : 'start',
                style: Theme.of(context).textTheme.bodySmall),
            Text(ar ? 'الأسبوع 40' : 'week 40',
                style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        if (overdue) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: scheme.errorContainer.withValues(alpha: 0.5),
            ),
            child: Text(
              ar
                  ? 'بعد الموعد: اتصلي بالقابلة أو وحدة الولادة لمراجعة موعدك، ولا تنتظري. راقبي حركة الجنين يومياً.'
                  : 'Past the due date: call your midwife or maternity unit to review your dates, and do not wait. Keep noting your baby\'s movements every day.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
        if (weekEntry != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: scheme.primary.withValues(alpha: 0.07),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  weekEntry.title(lang),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                if (weekEntry.steps.isNotEmpty)
                  Text(
                    weekEntry.steps.first.title(lang),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: _pickDueDate,
            child: Text(ar ? 'تغيير الموعد' : 'Change the date'),
          ),
        ),
      ],
    );
  }

  Week? _weekEntry(int planWeek) {
    for (final week in spec.weeks) {
      if (week.titleEn.startsWith('Week $planWeek:')) return week;
    }
    return spec.weeks.isEmpty ? null : spec.weeks.first;
  }
}
