import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import 'gestation.dart';
import '../../core/clock.dart';

/// The other ways to say when it started, one question per screen.
///
/// The front screen asks for the first day of her last period, because that is
/// the value the whole app counts from. Most people who know a different date
/// know it as a conception date or a transfer date, and neither of those is the
/// value the app stores. Each of them gets its own screen here, converts to the
/// equivalent last-period date through the one function in gestation.dart, and
/// then shows her the date it derived before she accepts it: a woman who knows
/// her transfer date does not think in last-period dates, so if she cannot see
/// what was derived she cannot catch it being wrong.
class DueDateAlternativesPage extends StatelessWidget {
  const DueDateAlternativesPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    return Scaffold(
      appBar: AppBar(title: Text(t('due_alt_title', lang))),
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 24, 24),
        children: [
          Card(
            child: ListTile(
              title: Text(t('due_alt_conception', lang)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => _ConceptionDatePage(state: state),
              )),
            ),
          ),
          Card(
            child: ListTile(
              title: Text(t('due_alt_transfer', lang)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => _TransferDatePage(state: state),
              )),
            ),
          ),
        ],
      ),
    );
  }
}

/// One question, one button, the derived date shown before she accepts it.
class _ConceptionDatePage extends StatefulWidget {
  const _ConceptionDatePage({required this.state});

  final AppState state;

  @override
  State<_ConceptionDatePage> createState() => _ConceptionDatePageState();
}

class _ConceptionDatePageState extends State<_ConceptionDatePage> {
  DateTime? _conception;

  Future<void> _pick() async {
    final now = appNow();
    final picked = await showDatePicker(
      context: context,
      initialDate: _conception ?? now.subtract(const Duration(days: 70)),
      firstDate: now.subtract(const Duration(days: 300)),
      lastDate: now,
    );
    if (picked != null) setState(() => _conception = picked);
  }

  Future<void> _save(DateTime lastPeriod) async {
    await widget.state.setDateFlag(kDueDateKey, dueDateFromLastPeriod(lastPeriod));
    if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final derived =
        _conception == null ? null : lastPeriodFromConception(_conception!);
    return Scaffold(
      appBar: AppBar(title: Text(t('due_alt_conception', lang))),
      body: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t('due_conception_question', lang),
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FilledButton.tonal(
                onPressed: _pick,
                child: Text(_conception == null
                    ? t('due_pick_date', lang)
                    : latDate(_conception!)),
              ),
            ),
            if (derived != null) ...[
              const SizedBox(height: 16),
              Text(
                t('due_counted_from', lang).replaceAll('{date}', latDate(derived)),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton(
                  onPressed: () => _save(derived),
                  child: Text(t('due_use_this', lang)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The same shape for an IVF transfer. The embryo's age is the one extra fact
/// this screen needs, and it defaults to day 5 because that is what most
/// transfers are; day 3 is one tap away for the ones that are not.
class _TransferDatePage extends StatefulWidget {
  const _TransferDatePage({required this.state});

  final AppState state;

  @override
  State<_TransferDatePage> createState() => _TransferDatePageState();
}

class _TransferDatePageState extends State<_TransferDatePage> {
  DateTime? _transfer;
  int _embryoDay = 5;

  Future<void> _pick() async {
    final now = appNow();
    final picked = await showDatePicker(
      context: context,
      initialDate: _transfer ?? now.subtract(const Duration(days: 60)),
      firstDate: now.subtract(const Duration(days: 300)),
      lastDate: now,
    );
    if (picked != null) setState(() => _transfer = picked);
  }

  Future<void> _save(DateTime lastPeriod) async {
    await widget.state.setDateFlag(kDueDateKey, dueDateFromLastPeriod(lastPeriod));
    if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final derived = _transfer == null
        ? null
        : lastPeriodFromTransfer(_transfer!, embryoDay: _embryoDay);
    return Scaffold(
      appBar: AppBar(title: Text(t('due_alt_transfer', lang))),
      body: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t('due_transfer_question', lang),
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FilledButton.tonal(
                onPressed: _pick,
                child: Text(_transfer == null
                    ? t('due_pick_date', lang)
                    : latDate(_transfer!)),
              ),
            ),
            const SizedBox(height: 12),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment<int>(value: 5, label: Text('day 5')),
                ButtonSegment<int>(value: 3, label: Text('day 3')),
              ],
              selected: {_embryoDay},
              onSelectionChanged: (s) => setState(() => _embryoDay = s.first),
            ),
            if (derived != null) ...[
              const SizedBox(height: 16),
              Text(
                t('due_counted_from', lang).replaceAll('{date}', latDate(derived)),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton(
                  onPressed: () => _save(derived),
                  child: Text(t('due_use_this', lang)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
