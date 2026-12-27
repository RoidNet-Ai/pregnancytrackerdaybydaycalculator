import 'package:material_ui/material_ui.dart';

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
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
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
                padding: const EdgeInsets.only(bottom: gapS),
                child: Text(section.subtitle(lang),
                    style: Theme.of(context).textTheme.bodySmall),
              ),
            if (section.items.isNotEmpty)
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    for (var i = 0; i < section.items.length; i++) ...[
                      if (i > 0) const Divider(height: 1),
                      ItemCard(item: section.items[i], lang: lang),
                    ],
                  ],
                ),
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
        padding: const EdgeInsets.fromLTRB(24, gapM, 24, 40),
        children: [
          if (section.subtitle(lang).isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: gapM),
              child: Text(section.subtitle(lang),
                  style: Theme.of(context).textTheme.bodyMedium),
            ),
          // One card holding every entry in the section, with a hairline
          // between the rows: a section of six entries is a list of six, not
          // six cards that happen to be stacked. A row that needs two lines
          // grows and its neighbours stay where they are.
          if (section.items.isNotEmpty)
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (var i = 0; i < section.items.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    ItemCard(item: section.items[i], lang: lang),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}
