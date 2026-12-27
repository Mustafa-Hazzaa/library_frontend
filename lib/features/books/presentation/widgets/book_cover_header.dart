import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';

class BookCoverHeader extends StatelessWidget {
  const BookCoverHeader({
    super.key,
    required this.coverUrl,
    required this.title,
    required this.isEditMode,
    required this.onPickCover,
  });

  final String coverUrl;
  final String title;
  final bool isEditMode;
  final VoidCallback onPickCover;

  static const double _heroHeight = 360;
  static const double _coverHeight = 210;

  String _formatCoverUrl(String url) {
    if (url.isEmpty) return '';
    if (url.contains('covers.openlibrary.org') &&
        !url.contains('default=')) {
      return url.contains('?') ? '$url&default=false' : '$url?default=false';
    }
    return url;
  }

  Widget _coverImage(String url, {BoxFit fit = BoxFit.cover}) {
    final formatted = _formatCoverUrl(url);
    if (formatted.isEmpty) {
      return const ColoredBox(
        color: Colors.black12,
        child: Center(
          child: Icon(
            Icons.menu_book,
            size: 36,
            color: Colors.black38,
          ),
        ),
      );
    }

    return CachedNetworkImage(
      imageUrl: formatted,
      fit: fit,
      placeholder: (_, _) => const ColoredBox(color: Colors.black12),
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topPadding = MediaQuery.paddingOf(context).top;

    return SizedBox(
      height: _heroHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRect(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
              child: _coverImage(coverUrl),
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
            top: topPadding + 4,
            left: 8,
            child: IconButton(
              style: IconButton.styleFrom(
                backgroundColor: Colors.black.withValues(alpha: 0.35),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.maybePop(context),
            ),
          ),
          Positioned(
            top: topPadding + 12,
            left: 56,
            right: 56,
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Positioned(
            top: topPadding + 56,
            left: 0,
            right: 0,
            child: Column(
              children: [
                GestureDetector(
                  onTap: onPickCover,
                  child: Container(
                    height: _coverHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isEditMode ? null : Colors.white.withValues(alpha: 0.85),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.35),
                          blurRadius: 20,
                          spreadRadius: 1,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: AspectRatio(
                      aspectRatio: 2 / 3,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: isEditMode || coverUrl.isNotEmpty
                            ? _coverImage(coverUrl)
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.upload_file_outlined,
                                    size: 36,
                                    color: Colors.black54,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Upload Cover',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.92),
                    foregroundColor: AppcColors.cerulean,
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: onPickCover,
                  icon: Icon(
                    isEditMode
                        ? Icons.photo_camera_outlined
                        : Icons.add_photo_alternate_outlined,
                    size: 18,
                  ),
                  label: Text(isEditMode ? 'Change Cover' : 'Choose Cover'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
