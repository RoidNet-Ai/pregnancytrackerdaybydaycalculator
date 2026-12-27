import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

/// Logging an entry, one question at a time.
///
/// The log used to be a single card with eight controls stacked in it: a column
/// of sliders and number boxes that a person had to read, parse and fill in
/// order, at the end of the day, on a phone, in the dark. The information was
/// never the problem - the same eight answers are still asked for here. What
/// changed is that each one gets a screen, a large label, one control, and a
/// button that says what happens next.
///
/// The note is the last step rather than a box beside the numbers, because it is
/// optional and a person should be able to finish the required part without
/// scrolling past it.
class LogStepsPage extends StatefulWidget {
  const LogStepsPage({super.key, required this.state});

  final AppState state;

  @override
  State<LogStepsPage> createState() => _LogStepsPageState();
}

class _LogStepsPageState extends State<LogStepsPage> {
  late final List<LogField> _fields = spec.logFields;
  late final Map<String, Object?> _values = {
    for (final field in _fields)
      field.key: field.kind == FieldKind.choice
          ? (field.choices.isEmpty ? '' : field.choices.first.value)
          : field.kind == FieldKind.text
              ? ''
              : field.min,
  };
  final TextEditingController _note = TextEditingController();
  int _step = 0;

  int get _total => _fields.length + 1; // the note is the last step

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await widget.state.addEntry(LogEntry(
      date: DateTime.now(),
      values: Map<String, Object?>.from(_values),
      note: _note.text.trim(),
    ));
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  void _back() {
    if (_step == 0) {
      Navigator.of(context).pop(false);
      return;
    }
    setState(() => _step--);
  }

  void _next() {
    if (_step == _total - 1) {
      _finish();
      return;
    }
    setState(() => _step++);
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final ar = lang == 'ar';
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isNote = _step == _fields.length;

    return Scaffold(
      appBar: AppBar(
        // The arrow in the bar leaves the flow and throws the answers away; the
        // Back button at the foot of the page goes to the previous question.
        // Two different intentions, two different controls - one button doing
        // both is how a person loses eight answers by stepping back once.
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(false),
          icon: const Icon(Icons.close),
          tooltip: t('cancel', lang),
        ),
        title: Text(
          '${t('step', lang)} ${lat(_step + 1)} ${t('step_of', lang)} ${lat(_total)}',
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 10, 24, 0),
              child: Row(
                children: [
                  for (var i = 0; i < _total; i++)
                    Expanded(
                      child: Container(
                        height: 5,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: i <= _step
                              ? scheme.primary
                              : scheme.primary.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              // One question, in the middle of the screen rather than pinned to
              // the top of an empty page: the eye lands on it and the thumb
              // reaches the buttons without a stretch.
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 16, 24, 16),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 32,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (isNote)
                        _NoteStep(controller: _note, lang: lang)
                      else
                        _FieldStep(
                          field: _fields[_step],
                          value: _values[_fields[_step].key],
                          lang: lang,
                          onChanged: (value) => setState(
                            () => _values[_fields[_step].key] = value,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 20),
              child: Row(
                children: [
                  if (_step > 0) ...[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _back,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(56),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(ar ? 'السابق' : 'Back'),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: _next,
                      child: Text(
                        _step == _total - 1
                            ? t('save', lang)
                            : (ar ? 'التالي' : 'Next'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One field, one screen: the label at the top in the largest type on the page,
/// then the single control that answers it.
class _FieldStep extends StatelessWidget {
  const _FieldStep({
    required this.field,
    required this.value,
    required this.lang,
    required this.onChanged,
  });

  final LogField field;
  final Object? value;
  final String lang;
  final ValueChanged<Object?> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          field.label(lang),
          style: theme.textTheme.headlineSmall?.copyWith(fontSize: 26),
        ),
        const SizedBox(height: 28),
        switch (field.kind) {
          FieldKind.choice => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final choice in field.choices)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ChoiceTile(
                      label: choice.label(lang),
                      selected: value == choice.value,
                      onTap: () => onChanged(choice.value),
                    ),
                  ),
              ],
            ),
          FieldKind.text => TextField(
              controller: TextEditingController(text: (value as String?) ?? ''),
              onChanged: onChanged,
              style: const TextStyle(fontSize: 20),
              decoration: const InputDecoration(hintText: ''),
            ),
          FieldKind.scale || FieldKind.number => _NumberStep(
              field: field,
              value: (value as num?) ?? field.min,
              lang: lang,
              onChanged: onChanged,
            ),
        },
        if (field.kind == FieldKind.number || field.kind == FieldKind.scale) ...[
          const SizedBox(height: 18),
          Text(
            field.kind == FieldKind.scale
                ? (lang == 'ar'
                    ? 'اسحبي الرقم أو استخدمي − و +'
                    : 'Drag the number, or use − and +')
                : (lang == 'ar'
                    ? 'استخدمي − و + للضبط الدقيق'
                    : 'Use − and + to set it exactly'),
            style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ],
    );
  }
}

/// A number, set with two large buttons and a slider. The buttons are what a
/// person actually uses for a blood pressure reading; the slider is there for
/// the scale questions, where a position is easier than a count.
class _NumberStep extends StatelessWidget {
  const _NumberStep({
    required this.field,
    required this.value,
    required this.lang,
    required this.onChanged,
  });

  final LogField field;
  final num value;
  final String lang;
  final ValueChanged<Object?> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final min = field.min;
    final max = field.max;
    final step = field.kind == FieldKind.scale ? 1 : 1;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _RoundButton(
              icon: Icons.remove,
              onTap: value > min ? () => onChanged((value - step).clamp(min, max)) : null,
            ),
            SizedBox(
              width: 140,
              child: Text(
                lat(value.round()),
                textAlign: TextAlign.center,
                style: theme.textTheme.displaySmall?.copyWith(
                  fontSize: 56,
                  height: 1,
                  color: scheme.primary,
                ),
              ),
            ),
            _RoundButton(
              icon: Icons.add,
              onTap: value < max ? () => onChanged((value + step).clamp(min, max)) : null,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Slider(
          value: value.toDouble().clamp(min.toDouble(), max.toDouble()),
          min: min.toDouble(),
          max: max.toDouble(),
          divisions: (max - min) > 0 ? (max - min) : null,
          onChanged: (v) => onChanged(v.round()),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(lat(min), style: theme.textTheme.bodySmall),
            Text(lat(max), style: theme.textTheme.bodySmall),
          ],
        ),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 64,
      height: 64,
      child: Material(
        color: onTap == null
            ? scheme.surfaceContainerHighest.withValues(alpha: 0.4)
            : scheme.primaryContainer,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Icon(icon, size: 30, color: scheme.onPrimaryContainer),
        ),
      ),
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: selected ? scheme.primaryContainer : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected
                  ? scheme.primary.withValues(alpha: 0.6)
                  : scheme.outlineVariant.withValues(alpha: 0.6),
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                color: selected ? scheme.primary : scheme.outline,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(label, style: const TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoteStep extends StatelessWidget {
  const _NoteStep({required this.controller, required this.lang});

  final TextEditingController controller;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t('notes', lang),
          style: theme.textTheme.headlineSmall?.copyWith(fontSize: 26),
        ),
        const SizedBox(height: 6),
        Text(
          t('optional', lang),
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: controller,
          maxLines: 6,
          style: const TextStyle(fontSize: 18, height: 1.5),
          decoration: InputDecoration(
            hintText: lang == 'ar'
                ? 'ما لاحظتِه اليوم، إن أردت'
                : 'Anything you noticed today, if you want to',
          ),
        ),
      ],
    );
  }
}
