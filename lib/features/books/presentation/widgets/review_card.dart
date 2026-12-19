import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/review.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.review,
    this.fullText = false,
    this.onTap,
    this.onLongPress,
  });

  final Review review;
  final bool fullText;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final comment = review.comment?.trim() ?? '';

    return Material(
      color: colors.secondary,
      elevation: 1,
      
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Avatar, name and rating.
              Row(
                children: [
                  CircleAvatar(
                    radius: 21,
                    backgroundColor: colors.primaryContainer,
                    foregroundColor: colors.onPrimaryContainer,
                    child: Text(
                      review.userName.trim().isNotEmpty
                          ? review.userName.trim()[0].toUpperCase()
                          : '?',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          review.userName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        if (review.createdAt != null)
                          Text(
                            DateFormat(
                              'MMM d, yyyy',
                              Localizations.localeOf(context)
                                  .toLanguageTag(),
                            ).format(review.createdAt!),
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  Icon(
                    Icons.star_rounded,
                    color: Colors.amber.shade700,
                    size: 22,
                  ),

                  const SizedBox(width: 4),

                  Text(
                    review.rating.toString(),
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                ],
              ),

              if (comment.isNotEmpty) ...[
                const SizedBox(height: 14),

                Text(
                  comment,
                  maxLines: fullText ? null : 3,
                  overflow: fullText
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurface,
                    height: 1.4,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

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
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colors.primary,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.rate_review_outlined,
                  color: colors.onPrimary,
                  size: 30,
                ),

                const SizedBox(height: 8),

                Text(
                  'See all reviews ($total)',
                  textAlign: TextAlign.center,
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}