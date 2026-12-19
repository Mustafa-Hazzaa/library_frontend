import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/destination_providers.dart';
import '../../domain/entities/destination.dart';
import '../widgets/rating_summary.dart';
import '../widgets/review_card.dart';

Future<void> openReviewsPage(BuildContext context, Destination destination) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ReviewsPage(destination: destination),
    ),
  );
}

class ReviewsPage extends ConsumerWidget {
  const ReviewsPage({super.key, required this.destination, this.onWriteReview});

  final Destination destination;
  final VoidCallback? onWriteReview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final reviewsAsync = ref.watch(destinationReviewsProvider(destination.id));

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: const Text('Reviews'),
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          reviewsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Could not load reviews'),
                  TextButton(
                    onPressed: () => ref.invalidate(
                      destinationReviewsProvider(destination.id),
                    ),
                    child: const Text('Try again'),
                  ),
                ],
              ),
            ),
            data: (reviews) {
              if (reviews.isEmpty) {
                return const Center(
                  child: Text(
                    'No reviews yet.\nBe the first to write one.',
                    textAlign: TextAlign.center,
                  ),
                );
              }

              return ListView.separated(
                // Bottom padding leaves room for the pinned button.
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
                itemCount: reviews.length + 1,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) {
                  if (i == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: RatingSummary(
                        rating: destination.rating,
                        reviewCount: destination.reviewCount,
                        breakdown: destination.ratingBreakdown,
                      ),
                    );
                  }
                  return ReviewCard(review: reviews[i - 1], fullText: true);
                },
              );
            },
          ),

          // The button stays pinned at the bottom.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _WriteReviewBar(
              onPressed: onWriteReview ??
                  () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('The review form comes next'),
                        ),
                      ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WriteReviewBar extends StatelessWidget {
  const _WriteReviewBar({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      // A fade so reviews slide softly under the button.
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [colors.surface.withValues(alpha: 0), colors.surface],
          stops: const [0, 0.35],
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton.icon(
                onPressed: onPressed,
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Write a review'),
                style: FilledButton.styleFrom(
                  backgroundColor: colors.secondary, // adventure orange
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
            ],
          ),
        ),
      ),
    );
  }
}