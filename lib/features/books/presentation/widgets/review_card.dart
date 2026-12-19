
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';



import '../../domain/entities/review.dart';

import 'star_rating.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.review,
    this.onPhotosTap,
    this.fullText = false,
  });

  final Review review;
  final VoidCallback? onPhotosTap;
  final bool fullText;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.white,
      elevation: 1,
      shadowColor: colors.onSurface.withValues(alpha: 0.2),
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => showReviewDetailsDialog(context, review),
        onLongPress: () {
          HapticFeedback.mediumImpact();
          showReviewActions(context, review);
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name and date.
              Row(
                children: [
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      review.author.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        color: colors.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    _shortDate(review.createdAt),
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Review text and photo stack.
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StarRating(
                          rating: review.rating.toDouble(),
                          size: 16,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          review.text,
                          maxLines: 4,
                          overflow: fullText
                              ? TextOverflow.visible
                              : TextOverflow.ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.onSurface,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Date formatting.
  static String _shortDate(DateTime date) {
    return DateFormat('MMM d').format(date);
  }
}

/// The last card of the carousel.
class SeeAllReviewsCard extends StatelessWidget {
  const SeeAllReviewsCard({
    super.key,
    required this.total,
    this.onTap,
  });

  final int total;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.primary,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              total > 0
                  ? 'See all $total reviews  →'
                  : 'See all reviews  →',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
