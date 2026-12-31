import 'package:material_ui/material_ui.dart';

class FavouriteButton extends StatefulWidget {
  const FavouriteButton({
    super.key,
    this.initialValue = false,
    this.onChanged,
  });

  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  @override
  State<FavouriteButton> createState() => _FavouriteButtonState();
}

class _FavouriteButtonState extends State<FavouriteButton> {
  late bool isFavourite = widget.initialValue;

  void _toggleFavourite() {
    setState(() {
      isFavourite = !isFavourite;
    });

    widget.onChanged?.call(isFavourite);
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _toggleFavourite,
      style: IconButton.styleFrom(
        backgroundColor: Colors.black.withValues(alpha: 0.35),
      ),
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, animation) {
          return ScaleTransition(
            scale: animation,
            child: child,
          );
        },
        child: Icon(
          isFavourite
              ? Icons.favorite
              : Icons.favorite_border,
          key: ValueKey(isFavourite),
          color: isFavourite ? Colors.red : Colors.white,
          size: 26,
        ),
      ),
    );
  }
}