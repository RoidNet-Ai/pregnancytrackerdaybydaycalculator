import 'package:material_ui/material_ui.dart';

import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

class GuidePage extends StatefulWidget {
  const GuidePage({super.key, required this.state, this.sectionId});
  final AppState state;

  /// Show one section rather than all of them, when a card opens the guide at
  /// the thing it points at. Null is the ordinary guide.
  final String? sectionId;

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
            (widget.sectionId == null || section.id == widget.sectionId) &&
            (_query.isEmpty ||
                section.title(lang).toLowerCase().contains(_query.toLowerCase()) ||
                section.items.any((item) => item
                    .title(lang)
                    .toLowerCase()
                    .contains(_query.toLowerCase()))))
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
          // One card, one idea.
          //
          // This page used to be a single card of rows that opened into a
          // paragraph, and the paragraph is what made the writing hard to read
          // without anyone being able to say why. The same words on their own
          // card, with the title as the card's heading, are read to the end.
          // Nothing is shortened and no sentence is split across two cards: an
          // entry is one thought, so an entry is one card.
          for (final item in section.items)
            Padding(
              padding: const EdgeInsets.only(bottom: gapM),
              child: Card(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title(lang),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: gapS),
                      Text(item.body(lang),
                          style: Theme.of(context).textTheme.bodyLarge),
                      if (item.source != null) ...[
                        const SizedBox(height: gapS),
                        Text(
                          sourceLabel(item.source!, lang),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
