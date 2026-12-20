import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../avatar_assets.dart';
import '../providers/profile_notifier.dart';

class AvatarScreen extends ConsumerStatefulWidget {
  const AvatarScreen({super.key});

  @override
  ConsumerState<AvatarScreen> createState() => _AvatarScreenState();
}

class _AvatarScreenState extends ConsumerState<AvatarScreen> {
  int? _selectedIndex;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(profileProvider).asData?.value;
    _selectedIndex = profile?.avatarIndex ?? 0;
  }

  Future<void> _save() async {
    final index = _selectedIndex;
    if (index == null || _saving) return;

    setState(() => _saving = true);
    try {
      await ref.read(profileProvider.notifier).updateAvatar(index);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.retry)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;

    const backgrounds = <Color>[
      Color(0xFFFFF3C4),
      Color(0xFFFFE0B2), 
      Color(0xFFFFD6D0), 
      Color(0xFFE8F5E9), 
      Color(0xFFE3F2FD),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          l10n.chooseAvatarTitle, 
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 28,
                crossAxisSpacing: 28,
                childAspectRatio: 1,
              ),
              itemCount: kAvatarCount,
              itemBuilder: (context, index) {
                final selected = _selectedIndex == index;
                final bg = backgrounds[index % backgrounds.length];

                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      AnimatedContainer(
                         duration: const Duration(milliseconds: 180),
                         width: double.infinity, 
                         height: double.infinity,
                         decoration: BoxDecoration(
                         shape: BoxShape.circle,
                         color: bg,
                        border: selected
                       ? Border.all(color: scheme.tertiary, width: 2.5)
                       : null,
                       ),
                     clipBehavior: Clip.antiAlias, 
                     child: Image.asset(
                    avatarAsset(index),
                    fit: BoxFit.cover,
                   errorBuilder: (_, __, ___) => Icon(
                    Icons.person_rounded,
                    size: 36,
                    color: scheme.primary,
                     ),
                     ),
                     ),

                      if (selected)
                        Positioned(
                          right: 2,
                          bottom: 2,
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: scheme.tertiary,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          SafeArea(
            minimum: const EdgeInsets.fromLTRB(24, 0, 24, 20),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: _selectedIndex == null || _saving ? null : _save,
                style: FilledButton.styleFrom(
                  backgroundColor: scheme.tertiary,
                  foregroundColor: scheme.onTertiary,
                  disabledBackgroundColor:
                      scheme.tertiary.withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 0,
                ),
                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        l10n.save,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: scheme.onTertiary,
                          fontWeight: FontWeight.w600,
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