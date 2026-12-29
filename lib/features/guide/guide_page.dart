import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

/// The guide as simple doors, never one long article scroll.
///
/// Owner rule 2026-12-29: pick a topic first, then short answer
/// cards, each expanding in place. Search jumps straight to
/// matching short answers across topics.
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
    final theme = Theme.of(context);
    final sections = spec.sections
        .where((s) => widget.sectionId == null || s.id == widget.sectionId)
        .toList();
    final q = _query.toLowerCase();
    final hits = <(Section, Item)>[
      if (q.isNotEmpty)
        for (final section in sections)
          for (final item in section.items)
            if (item.title(lang).toLowerCase().contains(q) ||
                item.body(lang).toLowerCase().contains(q))
              (section, item),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(t('guide', lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          Text(t('guide_hint', lang),
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(t('this_week_free', lang),
              style: theme.textTheme.bodyLarge
                  ?.copyWith(color: theme.colorScheme.primary)),
          const SizedBox(height: 14),
          TextField(
            decoration: InputDecoration(
              hintText: t('search', lang),
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onChanged: (value) => setState(() => _query = value.trim()),
          ),
          const SizedBox(height: 16),
          if (q.isNotEmpty) ...[
            if (hits.isEmpty) EmptyNote(t('nothing_found', lang)),
            for (final (section, item) in hits) ...[
              Text(section.title(lang),
                  style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant)),
              const SizedBox(height: 6),
              Card(
                clipBehavior: Clip.antiAlias,
                margin: const EdgeInsets.only(bottom: 12),
                child: ItemCard(item: item, lang: lang),
              ),
            ],
          ] else
            for (final section in sections)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 10),
                    leading: CircleAvatar(
                      backgroundColor:
                          theme.colorScheme.primary.withValues(alpha: 0.12),
                      child: Icon(Icons.menu_book_outlined,
                          color: theme.colorScheme.primary),
                    ),
                    title: Text(section.title(lang),
                        style: theme.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800)),
                    subtitle: Text(
                      section.subtitle(lang).isEmpty
                          ? '${lat(section.items.length)} ${t('items', lang)} · ${t('free_label', lang)}'
                          : section.subtitle(lang),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Icon(
                        lang == 'ar' ? Icons.chevron_left : Icons.chevron_right,
                        size: 28),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            SectionPage(section: section, state: widget.state),
                      ),
                    ),
                  ),
                ),
              ),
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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(section.title(lang))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, gapM, 20, 40),
        children: [
          if (section.subtitle(lang).isNotEmpty) ...[
            Text(section.subtitle(lang), style: theme.textTheme.bodyLarge),
            const SizedBox(height: gapM),
          ],
          // One short card per answer; tap opens the rest in place.
          for (final item in section.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ItemCard(item: item, lang: lang),
              ),
            ),
        ],
      ),
    );
  }
}
