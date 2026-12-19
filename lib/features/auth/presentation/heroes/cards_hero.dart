import 'package:material_ui/material_ui.dart';

import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';
import 'package:library_frontend/core/widgets/l10n.dart';

/// Sign up picture: two floating library cards. The front card shows the
/// name the person is typing, and a red scanner beam sweeps over it.
class CardsHero extends StatefulWidget {
  const CardsHero({super.key, required this.name});
  final String name;

  @override
  State<CardsHero> createState() => _CardsHeroState();
}

class _CardsHeroState extends State<CardsHero> with TickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
      vsync: this, duration: const Duration(seconds: 5))
    ..repeat(reverse: true);
  late final AnimationController _beam = AnimationController(
      vsync: this, duration: const Duration(seconds: 3))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _float.dispose();
    _beam.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _float,
      builder: (context, _) {
        final v = Curves.easeInOut.transform(_float.value);
        return Stack(
          children: [
            Positioned(
              left: 58,
              top: 46,
              child: Transform.translate(
                offset: Offset(0, 5 * v),
                child: Transform.rotate(
                  angle: 0.087 + 0.035 * v,
                  child: Container(
                    width: 290,
                    height: 150,
                    decoration: BoxDecoration(
                      color: BookColors.teal,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 58,
              top: 36,
              child: Transform.translate(
                offset: Offset(0, -7 * v),
                child: Transform.rotate(
                  angle: -0.07 + 0.026 * v,
                  child: _LibraryCard(name: widget.name, beam: _beam),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _LibraryCard extends StatelessWidget {
  const _LibraryCard({required this.name, required this.beam});
  final String name;
  final Animation<double> beam;

  static const _bars = [2, 4, 2, 2, 6, 2, 4, 2, 2, 4, 6, 2, 4];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SizedBox(
      width: 290,
      height: 150,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ColoredBox(
          color: BookColors.paper,
          child: Row(
            children: [
              const SizedBox(
                  width: 12, child: ColoredBox(color: BookColors.terracotta)),
              Expanded(
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(l10n.authCardHeader,
                                  style: BookText.sans(
                                      size: 10,
                                      color: const Color(0xFF3F362B),
                                      weight: FontWeight.w600,
                                      letterSpacing: BookText.tracking(context, 1.4))),
                              const Icon(Icons.auto_stories_outlined,
                                  size: 20, color: BookColors.ink),
                            ],
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  name.trim().isEmpty ? l10n.authCardNamePlaceholder : name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: BookText.serif(size: 22),
                                ),
                                Text(l10n.authCardSince,
                                    style: BookText.sans(size: 12)),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(children: [
                                for (final w in _bars)
                                  Padding(
                                    padding: const EdgeInsets.only(right: 2),
                                    child: SizedBox(
                                      width: w.toDouble(),
                                      height: 24,
                                      child: const ColoredBox(
                                          color: BookColors.ink),
                                    ),
                                  ),
                              ]),
                              Text('LIB-0000-0000',
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF3F362B),
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // The scanner beam.
                    AnimatedBuilder(
                      animation: beam,
                      builder: (context, _) => Positioned(
                        left: Curves.easeInOut.transform(beam.value) * 270,
                        top: 0,
                        bottom: 0,
                        width: 2,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            color: BookColors.terracotta,
                            boxShadow: [
                              BoxShadow(
                                  color: Color(0x80B4441F),
                                  blurRadius: 10,
                                  spreadRadius: 2),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

