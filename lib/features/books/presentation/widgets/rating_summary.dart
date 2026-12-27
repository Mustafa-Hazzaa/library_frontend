import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../../core/widgets/l10n.dart';
import 'star_rating.dart';

class RatingSummary extends StatelessWidget {
  const RatingSummary({
    super.key,
    required this.rating,
    required this.reviewCount,
    required this.breakdown,
    required this.selectedStar,
    required this.onStarSelected,
  });

  final double rating;
  final int reviewCount;
  final Map<int, int> breakdown;
  final int? selectedStar;
  final ValueChanged<int>? onStarSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final total = breakdown.values.fold<int>(0, (a, b) => a + b);

    final numberFormat =
        NumberFormat.decimalPattern(
            Localizations.localeOf(context).toLanguageTag(),
          )
          ..minimumFractionDigits = 1
          ..maximumFractionDigits = 1;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 110,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: rating, end: rating),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOutCubic,
                builder: (context, value, child) {
                  return Text(
                    numberFormat.format(value),
                    textAlign: TextAlign.center,
                    style: textTheme.displaySmall?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  );
                },
              ),
              StarRating(rating: rating, size: 18),
              const SizedBox(height: 4),
              Text(
                context.l10n.reviewCount(reviewCount),
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
        if (total > 0) ...[
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              children: [
                for (final star in [5, 4, 3, 2, 1])
                  _StarBar(
                    star: star,
                    count: breakdown[star] ?? 0,
                    total: total,
                    selected: selectedStar == star,
                    onTap: () => onStarSelected?.call(star),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _StarBar extends StatelessWidget {
  const _StarBar({
    required this.star,
    required this.count,
    required this.total,
    required this.selected,
    required this.onTap,
  });

  final int star;
  final int count;
  final int total;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final small = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: colors.onSurface.withValues(alpha: 0.8));

    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: selected
              ? colors.primary.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2.5),
          child: Row(
            children: [
              SizedBox(
                width: 40,
                child: Row(
                  children: [
                    Text(
                      numberFormat.format(star),
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.star, color: Color(0xFFFFD23F), size: 20),
                  ],
                ),
              ),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: count / total,
                    minHeight: 10,
                    backgroundColor: colors.onSurface.withValues(alpha: 0.1),
                    color: const Color(0xFFFFD23F),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 24,
                child: Text(
                  numberFormat.format(count),
                  textAlign: TextAlign.end,
                  style: small,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
