import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

class GuidePage extends StatefulWidget {
  const GuidePage({super.key, required this.state});
  final AppState state;

  @override
  State<GuidePage> createState() => _GuidePageState();
}

class _GuidePageState extends State<GuidePage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final sections = spec.sections
        .where((section) =>
            _query.isEmpty ||
            section.title(lang).toLowerCase().contains(_query.toLowerCase()) ||
            section.items.any((item) =>
                item.title(lang).toLowerCase().contains(_query.toLowerCase())))
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text(t('guide', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: t('search', lang),
              prefixIcon: const Icon(Icons.search),
            ),
            onChanged: (value) => setState(() => _query = value.trim()),
          ),
          if (sections.isEmpty) EmptyNote(t('nothing_found', lang)),
          for (final section in sections) ...[
            SectionLabel(section.title(lang)),
            if (section.subtitle(lang).isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8, left: 4, right: 4),
                child: Text(section.subtitle(lang),
                    style: Theme.of(context).textTheme.bodySmall),
              ),
            for (final item in section.items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ItemCard(item: item, lang: lang),
              ),
            Padding(
              padding: const EdgeInsets.only(left: 4, top: 2),
              child: Text('${lat(section.items.length)} ${t('items', lang)}',
                  style: Theme.of(context).textTheme.bodySmall),
            ),
          ],
        ],
      ),
    );
  }
}

class SectionPage extends StatelessWidget {
  const SectionPage({super.key, required this.section, required this.state});
  final Section section;
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    return Scaffold(
      // A browsing screen, not an article: this is the list of what a section
      // holds, so it keeps the tinted page and its cards. The white reading
      // surface belongs to the entry a person opens, the way the week page is.
      appBar: AppBar(title: Text(section.title(lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        children: [
          if (section.subtitle(lang).isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: gapM),
              child: Text(section.subtitle(lang),
                  style: Theme.of(context).textTheme.bodyMedium),
            ),
          for (final item in section.items)
            Padding(
              padding: const EdgeInsets.only(bottom: gapM),
              child: ItemCard(item: item, lang: lang),
            ),
        ],
      ),
    );
  }
}
