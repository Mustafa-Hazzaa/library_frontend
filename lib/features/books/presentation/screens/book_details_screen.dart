import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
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

  String _coverUrl(String? url) {
    if (url == null || url.isEmpty) return '';

    if (url.contains('covers.openlibrary.org') &&
        !url.contains('default=')) {
      return url.contains('?') ? '$url&default=false' : '$url?default=false';
    }

    return url;
  }

  Widget _coverImage(String? url, {BoxFit fit = BoxFit.cover}) {
    return CachedNetworkImage(
      imageUrl: _coverUrl(url),
      fit: fit,
      placeholder: (_, __) => const ColoredBox(
        color: Colors.black12,
      ),
      errorWidget: (_, __, ___) => const ColoredBox(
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
                          imageFilter: ImageFilter.blur(
                            sigmaX: 14,
                            sigmaY: 14,
                          ),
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
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: _coverImage(book.coverImageUrl),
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
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
              child: Text(
                context.l10n.customerReviews,
                style: theme.textTheme.titleLarge,
              ),
            ),
            CarouselSlider(
              options: CarouselOptions(
                height: 150,
                viewportFraction: 0.8,
                enlargeCenterPage: true,
                enlargeFactor: 0.2,
                enableInfiniteScroll: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 4),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
              ),
              items: _reviews.map((review) {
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
                );
              }).toList(),
            ),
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
                enableInfiniteScroll: true,
                autoPlay: true,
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
              top: BorderSide(
                color: Colors.black.withValues(alpha: 0.08),
              ),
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