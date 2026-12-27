// import 'package:material_ui/material_ui.dart';

// import 'package:library_frontend/features/auth/presentation/theme/book_theme.dart';

// /// A blank ruled sheet that flies past while the book riffles.
// class LeafPage extends StatelessWidget {
//   const LeafPage({super.key, required this.number});
//   final int number;

//   @override
//   Widget build(BuildContext context) {
//     return ColoredBox(
//       color: const Color(0xFFFBF6EA),
//       child: CustomPaint(
//         painter: _RulesPainter(),
//         child: Align(
//           alignment: Alignment.bottomCenter,
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 28),
//             child: Text('$number',
//                 style: BookText.serif(
//                     size: 13, color: const Color(0xFF8A7D68))),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _RulesPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final rule = Paint()
//       ..color = const Color(0xFFE6DBC4)
//       ..strokeWidth = 1;
//     for (var y = 80.0; y < size.height; y += 32) {
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), rule);
//     }
//     final margin = Paint()
//       ..color = const Color(0xFFE3A58F)
//       ..strokeWidth = 1;
//     canvas.drawLine(const Offset(56, 0), Offset(56, size.height), margin);
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
