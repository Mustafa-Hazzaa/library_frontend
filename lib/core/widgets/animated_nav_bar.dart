// import 'dart:ui';

// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/services.dart';

// import '../../app/theme.dart';

// class NavItem {
//   const NavItem({
//     required this.icon,
//     required this.activeIcon,
//     required this.label,
//     this.badge = 0,
//   });
//   final IconData icon;
//   final IconData activeIcon;
//   final String label;
//   final int badge; // 0 = no badge
// }

// class GlassNavBar extends StatefulWidget {
//   const GlassNavBar({
//     super.key,
//     required this.items,
//     required this.currentIndex,
//     required this.onTap,
//   });

//   final List<NavItem> items;
//   final int currentIndex;
//   final ValueChanged<int> onTap;

//   @override
//   State<GlassNavBar> createState() => _GlassNavBarState();
// }

// class _GlassNavBarState extends State<GlassNavBar> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final n = widget.items.length;

//     final barColor = isDark
//         ? const Color(0xB3141C1F)
//         : AppcColors.lightYellow.withValues(alpha: 0.78);
//     final capsuleColor = isDark
//         ? AppcColors.tropicalTeal.withValues(alpha: 0.25)
//         : AppcColors.softApricot.withValues(alpha: 0.85);
//     final borderColor = isDark
//         ? Colors.white.withValues(alpha: 0.10)
//         : AppcColors.cerulean.withValues(alpha: 0.15);
//     final selectedColor =
//         isDark ? AppcColors.tropicalTeal : AppcColors.cerulean;
//     final idleColor = isDark
//         ? AppcColors.lightYellow.withValues(alpha: 0.55)
//         : AppcColors.cerulean.withValues(alpha: 0.5);

//     return SafeArea(
//       top: false,
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(34),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
//             child: Container(
//               height: 68,
//               padding: const EdgeInsets.all(4),
//               decoration: BoxDecoration(
//                 color: barColor,
//                 borderRadius: BorderRadius.circular(34),
//                 border: Border.all(color: borderColor, width: 0.5),
//               ),
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   final itemWidth = constraints.maxWidth / n;
//                   int indexAt(double dx) =>
//                       (dx / itemWidth).floor().clamp(0, n - 1);

//                   return GestureDetector(
//                     behavior: HitTestBehavior.opaque,
//                     onTapDown: (_) => setState(() => _pressed = true),
//                     onTapCancel: () => setState(() => _pressed = false),
//                     onTapUp: (d) {
//                       setState(() => _pressed = false);
//                       HapticFeedback.selectionClick();
//                       widget.onTap(indexAt(d.localPosition.dx));
//                     },
//                     // hold and drag across the bar to switch tabs
//                     onHorizontalDragStart: (_) =>
//                         setState(() => _pressed = true),
//                     onHorizontalDragUpdate: (d) {
//                       final i = indexAt(d.localPosition.dx);
//                       if (i != widget.currentIndex) {
//                         HapticFeedback.selectionClick();
//                         widget.onTap(i);
//                       }
//                     },
//                     onHorizontalDragEnd: (_) =>
//                         setState(() => _pressed = false),
//                     onHorizontalDragCancel: () =>
//                         setState(() => _pressed = false),
//                     child: Stack(
//                       children: [
//                         // sliding capsule behind the selected tab
//                         AnimatedAlign(
//                           duration: const Duration(milliseconds: 350),
//                           curve: Curves.easeOutCubic,
//                           alignment: Alignment(
//                             n == 1
//                                 ? 0
//                                 : -1 + 2 * widget.currentIndex / (n - 1),
//                             0,
//                           ),
//                           child: AnimatedScale(
//                             scale: _pressed ? 1.08 : 1.0,
//                             duration: const Duration(milliseconds: 150),
//                             curve: Curves.easeOut,
//                             child: Container(
//                               width: itemWidth,
//                               height: 60,
//                               decoration: BoxDecoration(
//                                 color: capsuleColor,
//                                 borderRadius: BorderRadius.circular(30),
//                               ),
//                             ),
//                           ),
//                         ),
//                         Row(
//                           children: [
//                             for (var i = 0; i < n; i++)
//                               Expanded(
//                                 child: _TabButton(
//                                   item: widget.items[i],
//                                   selected: i == widget.currentIndex,
//                                   selectedColor: selectedColor,
//                                   idleColor: idleColor,
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _TabButton extends StatelessWidget {
//   const _TabButton({
//     required this.item,
//     required this.selected,
//     required this.selectedColor,
//     required this.idleColor,
//   });

//   final NavItem item;
//   final bool selected;
//   final Color selectedColor;
//   final Color idleColor;

//   @override
//   Widget build(BuildContext context) {
//     final color = selected ? selectedColor : idleColor;

//     return Center(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               AnimatedSwitcher(
//                 duration: const Duration(milliseconds: 200),
//                 transitionBuilder: (child, anim) =>
//                     ScaleTransition(scale: anim, child: child),
//                 child: Icon(
//                   selected ? item.activeIcon : item.icon,
//                   key: ValueKey(selected),
//                   size: 26,
//                   color: color,
//                 ),
//               ),
//               if (item.badge > 0)
//                 Positioned(
//                   top: -4,
//                   right: -10,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 5),
//                     constraints: const BoxConstraints(minWidth: 17),
//                     height: 17,
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: AppcColors.vibrantCoral,
//                       borderRadius: BorderRadius.circular(9),
//                     ),
//                     child: Text(
//                       item.badge > 99 ? '99+' : '${item.badge}',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//           const SizedBox(height: 2),
//           AnimatedDefaultTextStyle(
//             duration: const Duration(milliseconds: 200),
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
//               color: color,
//             ),
//             child: Text(item.label),
//           ),
//         ],
//       ),
//     );
//   }
// }