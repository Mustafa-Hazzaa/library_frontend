import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/book.dart';
import '../providers/favorites_controller.dart';
import 'favourite_button.dart';

class BookDetailsHeader extends ConsumerWidget {
  const BookDetailsHeader({super.key, required this.book});

  final Book book;

  static const double _heroHeight = 450;
  static const double _coverHeight = 290;
  static const double _titleCardHeight = 100;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final topPadding = MediaQuery.paddingOf(context).top;
    final isAdmin = ref.watch(authProvider).isAdmin;

    return Stack(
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
                  child: BookCoverImage(url: book.coverImageUrl),
                ),
              ),

              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0, 0.55, 1],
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
                          child: BookCoverImage(url: book.coverImageUrl),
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
                    backgroundColor: Colors.black.withValues(alpha: 0.35),
                    foregroundColor: Colors.white,
                  ),
                  icon: const BackButtonIcon(),
                  onPressed: () => Navigator.maybePop(context),
                ),
              ),

              if (!isAdmin)
              Positioned(
                top: topPadding + 4,
                right: 8,
                child: FavouriteButton(
                  onChanged: (isFavorite) async {
                    await ref
                        .read(favoritesControllerProvider.notifier)
                        .toggleFavorite(
                          bookId: book.id,
                          isFavorite: !isFavorite,
                        );
                  },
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
    );
  }
}

class BookCoverImage extends StatelessWidget {
  const BookCoverImage({super.key, required this.url, this.fit = BoxFit.cover});

  final String? url;
  final BoxFit fit;

  String get _coverUrl {
    final imageUrl = url ?? '';

    if (imageUrl.contains('covers.openlibrary.org') &&
        !imageUrl.contains('default=')) {
      return imageUrl.contains('?')
          ? '$imageUrl&default=false'
          : '$imageUrl?default=false';
    }

    return imageUrl;
  }

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: _coverUrl,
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
}
