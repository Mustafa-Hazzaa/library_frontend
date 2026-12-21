import 'package:material_ui/material_ui.dart';

import '../avatar_assets.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.avatarIndex,
    this.size = 104,
    this.onEdit,
  });

  final int avatarIndex;
  final double size;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pageColor = Theme.of(context).scaffoldBackgroundColor;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.secondaryContainer,
              border: Border.all(color: Colors.white, width: 4),
            ),
            child: Image.asset(
              avatarAsset(avatarIndex),
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Icon(
                Icons.person_rounded,
                size: size * 0.5,
                color: scheme.primary,
              ),
            ),
          ),
          if (onEdit != null)
            PositionedDirectional(
              end: -2,
              bottom: -2,
              child: Material(
                color: scheme.tertiary,
                shape: CircleBorder(
                  side: BorderSide(color: pageColor, width: 3),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onEdit,
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: Icon(
                      Icons.edit_rounded,
                      size: 16,
                      color: scheme.onTertiary,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}