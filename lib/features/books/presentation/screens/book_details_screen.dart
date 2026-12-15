import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/book.dart';

class BookDetailsScreen extends StatefulWidget {
  const BookDetailsScreen({
    super.key,
    required this.book,
  });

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

  final List<Map<String, dynamic>> _reviews = [
    {
      'name': 'Ahmed',
      'rating': 5.0,
      'comment': 'Amazing book! I really enjoyed reading it.',
    },
    {
      'name': 'Sara',
      'rating': 4.5,
      'comment': 'A beautiful story with a meaningful message.',
    },
    {
      'name': 'Omar',
      'rating': 4.0,
      'comment': 'Definitely worth reading. Highly recommended!',
    },
  ];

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

  /// Open Library returns a 1x1 placeholder instead of a 404 when a cover is
  /// missing. `default=false` makes it return a real 404 so `errorWidget`
  /// is shown instead of a broken thin line.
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
      placeholder: (_, __) => const ColoredBox(color: Colors.black12),
      errorWidget: (_, __, ___) => const ColoredBox(
        color: Colors.black12,
        child: Center(
          child: Icon(Icons.menu_book, size: 36, color: Colors.black38),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final l10n = context.l10n;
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
            // ───────── Hero + overlapping title card ─────────
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  height: _heroHeight,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Blurred background
                      ClipRect(
                        child: ImageFiltered(
                          imageFilter: ImageFilter.blur(
                            sigmaX: 14,
                            sigmaY: 14,
                          ),
                          child: _coverImage(book.coverImageUrl),
                        ),
                      ),

                      // Dark gradient overlay
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.20),
                              Colors.black.withValues(alpha: 0.50),
                            ],
                          ),
                        ),
                      ),

                      // Sharp cover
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
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: _coverImage(book.coverImageUrl),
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
                                Colors.black.withValues(alpha: 0.35),
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.maybePop(context),
                        ),
                      ),
                    ],
                  ),
                ),

                // Title card: half on the image, half below it
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: -_titleCardHeight / 2,
                  child: SizedBox(
                    height: _titleCardHeight,
                    child: Material(
                      color: Colors.white,
                      elevation: 6,
                      shadowColor: Colors.black.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(20),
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
                              l10n.writtenBy(book.author),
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

            // Reserve the space taken by the lower half of the title card
            const SizedBox(height: _titleCardHeight / 2 + 24),

            // ───────── Overview ─────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.overview,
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
                            maxLines:
                                _isOverviewExpanded ? null : _overviewCollapsedLines,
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
                                  _isOverviewExpanded = !_isOverviewExpanded;
                                });
                              },
                              child: Text(
                                _isOverviewExpanded
                                    ? l10n.readLess
                                    : l10n.readMore,
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),

            // ───────── Customer reviews (full width list) ─────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
              child: Text(
                l10n.customerReviews,
                style: theme.textTheme.titleLarge,
              ),
            ),

            SizedBox(
              height: 130,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _reviews.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final review = _reviews[i];
                  return SizedBox(
                    width: 280,
                    child: Card(
                      margin: EdgeInsets.zero,
                      color: AppcColors.softApricot,
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  review['name'],
                                  style: theme.textTheme.titleMedium,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: AppcColors.vibrantCoral,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 4),
                                    Text('${review['rating']}'),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              review['comment'],
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // ───────── You may also like (full width list) ─────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
              child: Text(
                l10n.youMayAlsoLike,
                style: theme.textTheme.titleLarge,
              ),
            ),

            SizedBox(
              height: 230,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: recommendations.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, i) {
                  final b = recommendations[i];
                  return SizedBox(
                    width: 120,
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
                },
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),

      // ───────── Add to Cart ─────────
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
              child: Text(l10n.addToCart),
            ),
          ),
        ),
      ),
    );
  }
}