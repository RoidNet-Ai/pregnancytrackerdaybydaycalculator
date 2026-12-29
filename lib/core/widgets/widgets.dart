import 'package:material_ui/material_ui.dart';

import '../l10n/strings.dart';
import '../theme/spacing.dart';

import '../../spec.dart';

/// What to call a source on screen. In Arabic an English source title would be
/// a sentence in another language in the middle of the page, so the Arabic
/// screens name the body in Arabic, by domain when the source itself carries no
/// Arabic name. The link stays checkable either way.
String sourceLabel(Source source, String lang) {
  if (lang != 'ar') return source.label;
  if (source.labelAr.isNotEmpty) return source.labelAr;
  final host = (Uri.tryParse(source.url)?.host ?? '').toLowerCase();
  const bodies = <String, String>{
    'nhs.uk': 'الصحة البريطانية',
    'nhs.wales': 'الصحة البريطانية في ويلز',
    'nice.org.uk': 'المعهد الوطني للصحة والرعاية',
    'gov.uk': 'موقع الحكومة البريطانية',
    'monashfodmap.com': 'جامعة موناش: برنامج فودماب',
    'fda.gov': 'إدارة الغذاء والدواء الأمريكية',
    'who.int': 'منظمة الصحة العالمية',
    'mhra.gov.uk': 'وكالة تنظيم الأدوية البريطانية',
    'yellowcard.mhra.gov.uk': 'وكالة تنظيم الأدوية البريطانية',
    'cdc.gov': 'مراكز السيطرة على الأمراض الأمريكية',
    'diabetes.org.uk': 'منظمة السكري البريطانية',
    'versusarthritis.org': 'منظمة التهاب المفاصل البريطانية',
    'bda.uk.com': 'رابطة أخصائيي التغذية البريطانية',
    'kentcht.nhs.uk': 'خدمة الصحة البريطانية في كينت',
    'gloshospitals.nhs.uk': 'مستشفيات غلوسترشير: الصحة البريطانية',
  };
  for (final entry in bodies.entries) {
    if (host == entry.key || host.endsWith('.${entry.key}')) return entry.value;
  }
  return host.isEmpty ? 'مصدر رسمي' : 'مصدر رسمي · $host';
}

/// One kind of block on a reading page: a soft ground, a heading in the
/// block's own colour, and the text in the page ink.
///
/// The tint identifies the kind of block. It is never the thing you read
/// through, so the body ink and the body size are the same in every block.
class TintBlock extends StatelessWidget {
  const TintBlock({
    super.key,
    this.label,
    required this.child,
    required this.accent,
    this.tint,
    this.labelStyle,
    this.mark = false,
    this.markGutter = false,
  });

  /// The heading. A block whose own sentence already says what it is about
  /// goes without one: a heading, a sentence and a caveat is three registers
  /// for two facts, and it reads as a form rather than as a card.
  final String? label;
  final Widget child;

  /// The heading's colour, and the hue the ground is made from.
  final Color accent;

  /// Overrides the ground when the block should be quieter than its heading.
  final Color? tint;

  /// Overrides the heading's size. A block whose heading is the thing you read
  /// first, like a red flag, asks for a larger one than a register on a week
  /// page.
  final TextStyle? labelStyle;

  /// A small solid dot in the accent colour before the heading.
  ///
  /// The mark is how one block in a run of blocks says it cannot wait. It adds
  /// a mark to the marked blocks and changes nothing on the others, so it can
  /// never read as "the rest can wait": their own words are still there.
  final bool mark;

  /// Reserves the mark's space when this block has none, so a run of blocks
  /// with and without a mark keeps one left edge for every heading.
  final bool markGutter;

  @override
  Widget build(BuildContext context) {
    final ground = tint ?? accent.withValues(alpha: 0.07);
    return Container(
      margin: const EdgeInsets.only(bottom: gapM),
      padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 18),
      decoration: BoxDecoration(
        color: ground,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label case final heading?) ...[
            Row(
              children: [
                if (mark || markGutter) ...[
                  if (mark)
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    heading,
                    style: (labelStyle ??
                            Theme.of(context).textTheme.titleSmall)
                        ?.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: gapS),
          ],
          child,
        ],
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    // The section heading carries the rhythm itself: a large gap above it,
    // where the previous subject ended, and a small one below, where its own
    // content starts. A page that spaces these by hand gets a different
    // number every time.
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, gapL, 0, gapS),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      ),
    );
  }
}

class Pill extends StatelessWidget {
  const Pill(this.text, {super.key, this.tone});
  final String text;
  final Color? tone;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: (tone ?? scheme.primary).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        // A pill holding a count with its unit ("27 من 36 خطوة") is longer than
        // the row it sits in on an Arabic phone; unbounded it pushed the row
        // 191 px past the edge. It wraps inside its own width instead.
        softWrap: true,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: tone ?? scheme.primary,
        ),
      ),
    );
  }
}

class ProgressLine extends StatelessWidget {
  const ProgressLine({super.key, required this.value, this.label});
  final double value;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 6),
        ],
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: value.clamp(0, 1),
            minHeight: 8,
            backgroundColor: scheme.surfaceContainerHighest,
          ),
        ),
      ],
    );
  }
}

/// The drawn silhouette for a size, when one exists.
///
/// Three subjects have art: the carrot, the lemon and the avocado. The rest are
/// words only, and a missing picture stays missing: a grey box beside "about the
/// size of a lentil" would be a placeholder where the sentence is the whole
/// point. Matched on the English size, which is the spec's own key, so the
/// Arabic page finds the same picture as the English one.
String? sizeArtAsset(String sizeEn) {
  switch (sizeEn.trim().toLowerCase()) {
    case 'a carrot':
      return 'assets/size/carrot.webp';
    case 'a lemon':
      return 'assets/size/lemon.webp';
    case 'an avocado':
      return 'assets/size/avocado.webp';
  }
  return null;
}

class ItemCard extends StatefulWidget {
  const ItemCard({super.key, required this.item, required this.lang, this.index});
  final Item item;
  final String lang;
  final int? index;

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    // A row, not a card. The screen that holds these puts them in one card
    // with hairlines between them: six entries are a list of six, not six
    // cards floating on a page, which is the same furniture the home screen
    // was cleared of.
    return InkWell(
      onTap: () => setState(() => _open = !_open),
      child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(18, 14, 14, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.title(widget.lang),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Icon(
                    _open ? Icons.expand_less : Icons.expand_more,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              if (_open) ...[
                const SizedBox(height: 10),
                ShortText(text: item.body(widget.lang), lang: widget.lang),
                if (item.source != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    sourceLabel(item.source!, widget.lang),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ],
          ),
        ),
    );
  }
}

/// Short readable text, never a newspaper wall (owner rule 2026-12-29).
///
/// Long content is split into sentences. Collapsed, only the first
/// short chunk shows (about two lines of meaning); "Read more"
/// opens the rest in small spaced paragraphs, two sentences each.
/// Nothing is deleted: the full text is one tap away, in place.
class ShortText extends StatefulWidget {
  const ShortText({super.key, required this.text, required this.lang, this.previewChars = 190});
  final String text;
  final String lang;
  final int previewChars;

  /// Sentences of [text], paragraph breaks kept as sentence breaks.
  static List<String> sentencesOf(String text) {
    final out = <String>[];
    for (final para in text.split(RegExp(r'\n+'))) {
      final clean = para.trim();
      if (clean.isEmpty) continue;
      for (final part in clean.split(RegExp(r'(?<=[.!؟?])\s+'))) {
        final v = part.trim();
        if (v.isNotEmpty) out.add(v);
      }
    }
    return out;
  }

  /// First chunk: whole sentences up to [previewChars].
  static List<String> previewOf(String text, int previewChars) {
    final all = sentencesOf(text);
    final out = <String>[];
    var len = 0;
    for (final sentence in all) {
      if (out.isNotEmpty && len + sentence.length > previewChars) break;
      out.add(sentence);
      len += sentence.length + 1;
      if (len >= previewChars) break;
    }
    return out;
  }

  @override
  State<ShortText> createState() => _ShortTextState();
}

class _ShortTextState extends State<ShortText> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyLarge?.copyWith(height: 1.55, fontSize: 17.5);
    final all = ShortText.sentencesOf(widget.text);
    if (all.isEmpty) return const SizedBox.shrink();
    final preview = ShortText.previewOf(widget.text, widget.previewChars);
    final hasMore = preview.length < all.length;
    final shown = _open ? all : preview;
    // Group two sentences per paragraph so no block is a wall.
    final paras = <String>[];
    for (var i = 0; i < shown.length; i += 2) {
      paras.add(shown.skip(i).take(2).join(' '));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < paras.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          Text(paras[i], style: style),
        ],
        if (hasMore)
          TextButton.icon(
            onPressed: () => setState(() => _open = !_open),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              minimumSize: const Size(0, 44),
            ),
            icon: Icon(_open ? Icons.expand_less : Icons.expand_more, size: 22),
            label: Text(
              _open ? t('show_less', widget.lang) : t('read_more', widget.lang),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
          ),
      ],
    );
  }
}

class EmptyNote extends StatelessWidget {
  const EmptyNote(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ),
    );
  }
}

/// A heading that wraps as two even lines instead of leaving one word alone.
///
/// A title that wraps with a single word on its second line reads as a block
/// that has drifted, and in Arabic - where every line is flush right - the
/// orphan sits alone under a long first line and pulls the eye to the gap. This
/// measures the string at the width it will be drawn at and, when it would wrap,
/// breaks it at the word boundary nearest the middle. Not a word changes: it is
/// the same sentence with one more space turned into a line break.
class BalancedHeading extends StatelessWidget {
  const BalancedHeading(
    this.text, {
    super.key,
    this.style,
    this.textAlign = TextAlign.start,
  });

  final String text;
  final TextStyle? style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final effective = DefaultTextStyle.of(context).style.merge(style);
    final direction = Directionality.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        if (!maxWidth.isFinite || maxWidth <= 0) {
          return Text(text, style: style, textAlign: textAlign);
        }
        double widthOf(String line) {
          final painter = TextPainter(
            text: TextSpan(text: line, style: effective),
            textDirection: direction,
            maxLines: 1,
          )..layout();
          final width = painter.width;
          painter.dispose();
          return width;
        }

        if (widthOf(text) <= maxWidth) {
          return Text(text, style: style, textAlign: textAlign);
        }
        final words = text.split(' ');
        var split = -1;
        var closest = double.infinity;
        for (var i = 1; i < words.length; i++) {
          final first = words.take(i).join(' ');
          final second = words.skip(i).join(' ');
          final a = widthOf(first);
          final b = widthOf(second);
          if (a > maxWidth || b > maxWidth) continue;
          final difference = (a - b).abs();
          if (difference < closest) {
            closest = difference;
            split = i;
          }
        }
        // Nothing splits into two lines that both fit: leave it to the text
        // engine rather than inventing a break it cannot honour.
        if (split < 0) return Text(text, style: style, textAlign: textAlign);
        final balanced =
            '${words.take(split).join(' ')}\n${words.skip(split).join(' ')}';
        return Text(balanced, style: style, textAlign: textAlign);
      },
    );
  }
}
