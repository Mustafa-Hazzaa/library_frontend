import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

class HomeBookCover extends StatelessWidget {
  const HomeBookCover({
    super.key,
    required this.url,
    required this.width,
    required this.height,
  });
 
  final String? url;
  final double width;
  final double height;
 
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final imageUrl = url;
 
    final placeholder = ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Icon(Icons.menu_book, color: colors.onSurfaceVariant),
    );
 
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: imageUrl == null || imageUrl.isEmpty
            ? placeholder
            : CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}
 