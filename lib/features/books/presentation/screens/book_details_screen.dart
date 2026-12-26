import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/features/books/presentation/screens/book_form_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/book.dart';
import '../providers/book_recommendations_provider.dart';
import '../providers/book_reviews_provider.dart';
import '../widgets/review_card.dart';
import 'reviews_screen.dart';

import '../../../cart/presentation/widgets/add_to_cart.dart';

class BookDetailsScreen extends ConsumerStatefulWidget {
  const BookDetailsScreen({
    super.key,
    required this.book,
    this.isAdmin = false,
  });

  final Book book;
  final bool isAdmin;

  @override
  ConsumerState<BookDetailsScreen> createState() =>
      _BookDetailsScreenState();
}

class _BookDetailsScreenState
    extends ConsumerState<BookDetailsScreen> {
  static const double _heroHeight = 450;
  static const double _coverHeight = 290;
  static const double _titleCardHeight = 96;
  static const int _overviewCollapsedLines = 4;

  bool _isOverviewExpanded = false;
  bool _isDeleting = false;

  // Book cover
  String _coverUrl(String? url) {
    if (url == null || url.isEmpty) return '';

    if (url.contains('covers.openlibrary.org') &&
        !url.contains('default=')) {
      return url.contains('?')
          ? '$url&default=false'
          : '$url?default=false';
    }

    return url;
  }

  Widget _coverImage(
    String? url, {
    BoxFit fit = BoxFit.cover,
  }) {
    return CachedNetworkImage(
      imageUrl: _coverUrl(url),
      fit: fit,
      placeholder: (_, _) => const ColoredBox(
        color: Colors.black12,
      ),
      errorWidget: (_, _, _) => const ColoredBox(
        color: Colors.black12,
        child: Center(
          child: Icon(
            Icons.menu_book,
            size: 36,
            color: Colors.black38,
          ),
        ),
      ),
    );
  }


 Future<void> _handleEdit() async {
  final result = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BookFormScreen(bookId: widget.book.id)
    ),
  );

  if (result == null || !mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Updated: ${result['title']}')),
  );
}


Future<void> _handleDelete() async {
  if (_isDeleting) return;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Delete Book'),
      content: Text('Are you sure you want to delete "${widget.book.title}"?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFC62828),
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );

  if (confirmed != true || !mounted) return;

  setState(() => _isDeleting = true);
  try {
    if (!mounted) return;
    Navigator.of(context).pop(true);
  } finally {
    if (mounted) {
      setState(() => _isDeleting = false);
    }
  }
}

Widget _buildBottomBar() {
  if (!widget.isAdmin) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppcColors.cerulean,
          foregroundColor: Colors.white,
        ),
        onPressed: () => addToCart(context, ref, widget.book),
        child: Text(context.l10n.addToCart),
      ),
    );
  }

  return Row(
    children: [
      Expanded(
        child: SizedBox(
          height: 52,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppcColors.cerulean,
              foregroundColor: Colors.white,
            ),
            onPressed: _isDeleting ? null : _handleEdit,
            icon: const Icon(Icons.edit_outlined, size: 20),
            label: const Text('Edit Book'),
          ),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: SizedBox(
          height: 52,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC62828),
              foregroundColor: Colors.white,
            ),
            onPressed: _isDeleting ? null : _handleDelete,
            icon: _isDeleting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.delete_outline, size: 20),
            label: const Text('Delete Book'),
          ),
        ),
      ),
    ],
  );
}

  // Customer reviews
  Widget _buildReviews() {
    final theme = Theme.of(context);
    final book = widget.book;

    final reviewsAsync = ref.watch(
      bookReviewsProvider(book.id),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            20, 28, 20, 12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  context.l10n.customerReviews,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              TextButton(
                onPressed: () {
                  openReviewsPage(context, book);
                },
                child: Text(context.l10n.seeAll),
              ),
            ],
          ),
        ),

        reviewsAsync.when(
          loading: () => const SizedBox(
            height: 180,
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),

          error: (error, stackTrace) => SizedBox(
            height: 150,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    context.l10n.couldNotLoadReviews,
                  ),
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
          ),

          data: (reviews) {
            if (reviews.isEmpty) {
              return SizedBox(
                height: 120,
                child: Center(
                  child: Text(
                    context.l10n.noReviewsYet,
                  ),
                ),
              );
            }

            return CarouselSlider(
              options: CarouselOptions(
                height: 185,
                viewportFraction: 0.85,
                enlargeCenterPage: true,
                enlargeFactor: 0.15,
                enableInfiniteScroll: reviews.length > 1,
                autoPlay: reviews.length > 1,
                autoPlayInterval: const Duration(seconds: 5),
                autoPlayAnimationDuration:
                    const Duration(milliseconds: 800),
              ),
              items: reviews.map((review) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: ReviewCard(
                    review: review,
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  // Recommended books
  Widget _buildRecommendations() {
    final theme = Theme.of(context);
    final book = widget.book;

    final recommendationsAsync = ref.watch(
      bookRecommendationsProvider(book.id),
    );

    return recommendationsAsync.when(
      loading: () => const SizedBox(
        height: 230,
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),

      error: (error, stackTrace) => SizedBox(
        height: 150,
        child: Center(
          child: TextButton.icon(
            onPressed: () {
              ref.invalidate(
                bookRecommendationsProvider(book.id),
              );
            },
            icon: const Icon(Icons.refresh),
            label: Text(context.l10n.retry),
          ),
        ),
      ),

      data: (recommendations) {
        if (recommendations.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                20, 28, 20, 12,
              ),
              child: Text(
                context.l10n.youMayAlsoLike,
                style: theme.textTheme.titleLarge,
              ),
            ),

            CarouselSlider(
              options: CarouselOptions(
                height: 230,
                viewportFraction: 0.45,
                enlargeCenterPage: false,
                enableInfiniteScroll:
                    recommendations.length > 1,
                autoPlay: recommendations.length > 1,
                autoPlayInterval:
                    const Duration(seconds: 4),
                autoPlayAnimationDuration:
                    const Duration(milliseconds: 800),
              ),
              items: recommendations.map((recommendedBook) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            width: double.infinity,
                            child: _coverImage(
                              recommendedBook.coverImageUrl,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        recommendedBook.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                      Text(
                        recommendedBook.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppcColors.cerulean,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final theme = Theme.of(context);
    final topPadding = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: AppcColors.lightYellow,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book cover and background
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  height: _heroHeight,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRect(
                        child: ImageFiltered(
                          imageFilter: ImageFilter.blur(
                            sigmaX: 14,
                            sigmaY: 14,
                          ),
                          child: _coverImage(
                            book.coverImageUrl,
                          ),
                        ),
                      ),

                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0.0, 0.55, 1.0],
                            colors: [
                              Colors.black.withValues(
                                alpha: 0.20,
                              ),
                              Colors.black.withValues(
                                alpha: 0.35,
                              ),
                              AppcColors.lightYellow,
                            ],
                          ),
                        ),
                      ),

                      // Main book cover
                      Positioned(
                        top: topPadding + 44,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            height: _coverHeight,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(
                                    alpha: 0.55,
                                  ),
                                  blurRadius: 25,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: AspectRatio(
                              aspectRatio: 2 / 3,
                              child: Hero(
                                tag: 'book-cover-${book.id}',
                                child: ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(8),
                                  child: _coverImage(
                                    book.coverImageUrl,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Back button
                      Positioned(
                        top: topPadding + 4,
                        left: 8,
                        child: IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor:
                                Colors.black.withValues(
                              alpha: 0.35,
                            ),
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () =>
                              Navigator.maybePop(context),
                        ),
                      ),
                    ],
                  ),
                ),

                // Book title and author
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: -_titleCardHeight / 2,
                  child: SizedBox(
                    height: _titleCardHeight,
                    child: Material(
                      color: Colors.transparent,
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Text(
                              book.title,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.headlineSmall
                                  ?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              context.l10n.writtenBy(book.author),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppcColors.cerulean,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: _titleCardHeight / 2 + 24,
            ),

            // Overview
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.overview,
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final descriptionStyle =
                          theme.textTheme.bodyMedium;

                      final textPainter = TextPainter(
                        text: TextSpan(
                          text: book.description,
                          style: descriptionStyle,
                        ),
                        maxLines: _overviewCollapsedLines,
                        textDirection: Directionality.of(context),
                        textScaler: MediaQuery.textScalerOf(context),
                      )..layout(
                          maxWidth: constraints.maxWidth,
                        );

                      final isLong = textPainter.didExceedMaxLines;

                      textPainter.dispose();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book.description,
                            style: descriptionStyle,
                            maxLines: _isOverviewExpanded
                                ? null
                                : _overviewCollapsedLines,
                            overflow: _isOverviewExpanded
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis,
                          ),

                          if (isLong)
                            TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: const Size(0, 36),
                                tapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: () {
                                setState(() {
                                  _isOverviewExpanded =
                                      !_isOverviewExpanded;
                                });
                              },
                              child: Text(
                                _isOverviewExpanded
                                    ? context.l10n.readLess
                                    : context.l10n.readMore,
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),

            // Customer reviews
            _buildReviews(),

            // Recommended books
            _buildRecommendations(),

            const SizedBox(height: 24),
          ],
        ),
      ),

      // Bottom cart button
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            20, 12, 20, 12,
          ),
          decoration: BoxDecoration(
            color: AppcColors.lightYellow,
            border: Border(
              top: BorderSide(
                color: Colors.black.withValues(
                  alpha: 0.08,
                ),
              ),
            ),
          ),
          child: _buildBottomBar(),
        ),
      ),
    );
  }
}