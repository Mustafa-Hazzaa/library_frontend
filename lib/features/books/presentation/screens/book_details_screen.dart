import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/review.dart';
import '../providers/book_reviews_provider.dart';
import 'reviews_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart' show Consumer;
import '../../../cart/presentation/widgets/add_to_cart.dart';

class BookDetailsScreen extends StatefulWidget {
  const BookDetailsScreen({super.key, required this.book});

  final Book book;

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  static const double _heroHeight = 450;
  static const double _coverHeight = 290;
  static const double _titleCardHeight = 96;
  static const int _overviewCollapsedLines = 4;

  bool _isOverviewExpanded = false;

  final List<Book> _recommendedBooks = [
    Book(
      id: 1001,
      title: 'Atomic Habits',
      author: 'James Clear',
      description: 'A book about building good habits.',
      genre: 'Self-help',
      available: true,
      publicationYear: 2018,
      averageRating: 4.8,
      coverImageUrl:
          'https://covers.openlibrary.org/b/isbn/9780735211292-L.jpg',
    ),
    Book(
      id: 1002,
      title: '1984',
      author: 'George Orwell',
      description: 'A classic dystopian novel.',
      genre: 'Fiction',
      available: true,
      publicationYear: 1949,
      averageRating: 4.7,
      coverImageUrl:
          'https://covers.openlibrary.org/b/isbn/9780451524935-L.jpg',
    ),
    Book(
      id: 1003,
      title: 'The Alchemist',
      author: 'Paulo Coelho',
      description: 'A journey of dreams and discovery.',
      genre: 'Fiction',
      available: true,
      publicationYear: 1988,
      averageRating: 4.8,
      coverImageUrl:
          'https://covers.openlibrary.org/b/isbn/9780061122415-L.jpg',
    ),
  ];

  String _coverUrl(String? url) {
    if (url == null || url.isEmpty) return '';

    if (url.contains('covers.openlibrary.org') && !url.contains('default=')) {
      return url.contains('?') ? '$url&default=false' : '$url?default=false';
    }

    return url;
  }

  Widget _coverImage(String? url, {BoxFit fit = BoxFit.cover}) {
    return CachedNetworkImage(
      imageUrl: _coverUrl(url),
      fit: fit,
      placeholder: (_, _) => const ColoredBox(color: Colors.black12),
      errorWidget: (_, _, _) => const ColoredBox(
        color: Colors.black12,
        child: Center(
          child: Icon(Icons.menu_book, size: 36, color: Colors.black38),
        ),
      ),
    );
  }

  Widget _buildReviews(BuildContext context) {
    final theme = Theme.of(context);
    final book = widget.book;

    return Consumer(
      builder: (context, ref, _) {
        final reviewsAsync = ref.watch(bookReviewsProvider(book.id));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.l10n.customerReviews,
                    style: theme.textTheme.titleLarge,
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
                height: 150,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stackTrace) => SizedBox(
                height: 150,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(context.l10n.couldNotLoadReviews),
                      TextButton(
                        onPressed: () {
                          ref.invalidate(bookReviewsProvider(book.id));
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
                    child: Center(child: Text(context.l10n.noReviewsYet)),
                  );
                }

                return CarouselSlider(
                  options: CarouselOptions(
                    height: 150,
                    viewportFraction: 0.8,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.2,
                    enableInfiniteScroll: reviews.length > 1,
                    autoPlay: reviews.length > 1,
                    autoPlayInterval: const Duration(seconds: 4),
                    autoPlayAnimationDuration: const Duration(
                      milliseconds: 800,
                    ),
                  ),
                  items: reviews.map((review) {
                    return _ReviewCard(review: review);
                  }).toList(),
                );
              },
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

    final recommendations = _recommendedBooks
        .where((b) => b.id != book.id && b.title != book.title)
        .toList();

    return Scaffold(
      backgroundColor: AppcColors.lightYellow,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                          imageFilter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                          child: _coverImage(book.coverImageUrl),
                        ),
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0.0, 0.55, 1.0],
                            colors: [
                              Colors.black.withValues(alpha: 0.20),
                              Colors.black.withValues(alpha: 0.35),
                              AppcColors.lightYellow,
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: topPadding + 44,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            height: _coverHeight,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.55),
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
                                  borderRadius: BorderRadius.circular(8),
                                  child: _coverImage(book.coverImageUrl),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: topPadding + 4,
                        left: 8,
                        child: IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.35,
                            ),
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.maybePop(context),
                        ),
                      ),
                    ],
                  ),
                ),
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
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              book.title,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              context.l10n.writtenBy(book.author),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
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
            const SizedBox(height: _titleCardHeight / 2 + 24),

            // Overview
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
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
                      final descriptionStyle = theme.textTheme.bodyMedium;

                      final textPainter = TextPainter(
                        text: TextSpan(
                          text: book.description,
                          style: descriptionStyle,
                        ),
                        maxLines: _overviewCollapsedLines,
                        textDirection: Directionality.of(context),
                        textScaler: MediaQuery.textScalerOf(context),
                      )..layout(maxWidth: constraints.maxWidth);

                      final isLong = textPainter.didExceedMaxLines;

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
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: () {
                                setState(() {
                                  _isOverviewExpanded = !_isOverviewExpanded;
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

            // API-backed customer reviews
            _buildReviews(context),

            // Recommendations
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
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
                enableInfiniteScroll: recommendations.length > 1,
                autoPlay: recommendations.length > 1,
                autoPlayInterval: const Duration(seconds: 4),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
              ),
              items: recommendations.map((b) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            width: double.infinity,
                            child: _coverImage(b.coverImageUrl),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        b.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                      Text(
                        b.author,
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
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          decoration: BoxDecoration(
            color: AppcColors.lightYellow,
            border: Border(
              top: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
            ),
          ),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppcColors.cerulean,
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: Text(context.l10n.addToCart),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: AppcColors.softApricot,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    review.userName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: AppcColors.vibrantCoral,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text('${review.rating}/5'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
                child: Consumer(
                  builder: (context, ref, _) => FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppcColors.cerulean,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => addToCart(context, ref, book),
                    child: Text(context.l10n.addToCart),
                  ),
                ),
            ),
          ],
        ),
      ),
    );
  }
}
