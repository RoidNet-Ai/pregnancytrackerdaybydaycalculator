import 'package:material_ui/material_ui.dart';

/// What is being loaded. One shape per kind of screen, because a skeleton that
/// is the same three grey bars everywhere tells her nothing about what is
/// coming.
enum SkeletonKind { priceCards, clinicRows, feedingRows }

/// The shape of the thing that has not arrived yet.
///
/// This replaces a spinner. A spinner says the app is doing something; a
/// skeleton says what is about to be there, which is the only useful thing to
/// say while she waits. It is static on purpose: a shimmer is motion that
/// means "busy", and the whole point of the skeleton is that the shape already
/// tells her that.
///
/// The blocks take the page's own grey, not a colour of their own: a coloured
/// placeholder reads as content that has loaded.
///
///   Skeleton(kind: SkeletonKind.clinicRows)
class Skeleton extends StatelessWidget {
  const Skeleton({super.key, required this.kind, this.rows});

  final SkeletonKind kind;

  /// Overrides the default count, when the screen knows how many it expects.
  final int? rows;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final block = scheme.onSurfaceVariant.withValues(alpha: 0.10);
    final strong = scheme.onSurfaceVariant.withValues(alpha: 0.16);

    Widget bar(double widthFactor, double height, {Color? color}) => FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: widthFactor,
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: color ?? block,
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
        );

    switch (kind) {
      case SkeletonKind.priceCards:
        return Column(
          children: [
            for (var i = 0; i < (rows ?? 3); i++)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                decoration: BoxDecoration(
                  border: Border.all(color: strong.withValues(alpha: 0.6)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    bar(0.55, 14, color: strong),
                    const SizedBox(height: 10),
                    bar(0.35, 22, color: strong),
                    const SizedBox(height: 14),
                    bar(1.0, 44),
                  ],
                ),
              ),
          ],
        );

      case SkeletonKind.clinicRows:
        return Column(
          children: [
            for (var i = 0; i < (rows ?? 6); i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(color: block, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          bar(0.7, 13, color: strong),
                          const SizedBox(height: 8),
                          bar(0.45, 11),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );

      case SkeletonKind.feedingRows:
        return Column(
          children: [
            for (var i = 0; i < (rows ?? 4); i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(color: strong, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          bar(i.isEven ? 0.5 : 0.62, 13, color: strong),
                          const SizedBox(height: 8),
                          bar(i.isEven ? 0.3 : 0.24, 11),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
    }
  }
}
