
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/review.dart';
import '../providers/book_reviews_provider.dart';

Future<void> openReviewsPage(
  BuildContext context,
  Book book,
) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ReviewsPage(book: book),
    ),
  );
}

class ReviewsPage extends ConsumerWidget {
  const ReviewsPage({
    super.key,
    required this.book,
    this.onWriteReview,
  });

  final Book book;
  final VoidCallback? onWriteReview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reviewsAsync = ref.watch(bookReviewsProvider(book.id));
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: AppcColors.lightYellow,
      appBar: AppBar(
        title: Text(context.l10n.reviewsTitle),
        backgroundColor: AppcColors.lightYellow,
        foregroundColor: colors.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          reviewsAsync.when(
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (_, _) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(context.l10n.couldNotLoadReviews),
                  TextButton(
                    onPressed: () {
                      ref.invalidate(
                        bookReviewsProvider(book.id),
                      );
                    },
                    child: Text(context.l10n.retry),
                  ),
                ],
              ),
            ),
            data: (reviews) {
              if (reviews.isEmpty) {
                return Center(
                  child: Text(
                    context.l10n.noReviewsYet,
                    textAlign: TextAlign.center,
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  8,
                  20,
                  110,
                ),
                itemCount: reviews.length + 1,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _RatingSummary(
                        rating: book.averageRating,
                        reviewCount: reviews.length,
                      ),
                    );
                  }

                  return _ReviewCard(
                    review: reviews[index - 1],
                  );
                },
              );
            },
          ),

          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: 0,
            child: _WriteReviewBar(
              onPressed: onWriteReview ??
                  () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          context.l10n.reviewFormComingSoon,
                        ),
                      ),
                    );
                  },
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingSummary extends StatelessWidget {
  const _RatingSummary({
    required this.rating,
    required this.reviewCount,
  });

  final double rating;
  final int reviewCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: AppcColors.softApricot,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Column(
              children: [
                Text(
                  rating.toStringAsFixed(1),
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      index < rating.round()
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: AppcColors.vibrantCoral,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                context.l10n.reviewCount(reviewCount),
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.review,
  });

  final Review review;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: AppcColors.softApricot,
      elevation: 0,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppcColors.cerulean,
                  foregroundColor: Colors.white,
                  child: Text(
                    review.userName.isEmpty
                        ? '?'
                        : review.userName[0].toUpperCase(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    review.userName,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(
                  Icons.star_rounded,
                  color: AppcColors.vibrantCoral,
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  '${review.rating}/5',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            if (review.comment != null &&
                review.comment!.trim().isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                review.comment!,
                style: theme.textTheme.bodyMedium,
              ),
            ],
            if (review.createdAt != null) ...[
              const SizedBox(height: 10),
              Text(
                _formatDate(review.createdAt!),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.black54,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final localDate = date.toLocal();

    return '${localDate.day.toString().padLeft(2, '0')}/'
        '${localDate.month.toString().padLeft(2, '0')}/'
        '${localDate.year}';
  }
}

class _WriteReviewBar extends StatelessWidget {
  const _WriteReviewBar({
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppcColors.lightYellow.withValues(alpha: 0),
            AppcColors.lightYellow,
          ],
          stops: const [0, 0.35],
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 16),
          child: Center(
            child: FilledButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.edit_outlined),
              label: Text(context.l10n.writeReview),
              style: FilledButton.styleFrom(
                backgroundColor: colors.secondary,
                foregroundColor: colors.onSecondary,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 14,
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
