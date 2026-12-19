// import 'package:library_frontend/features/books/domain/entities/book.dart';
// import 'package:library_frontend/features/cart/domain/entities/cart_order.dart';
// import 'package:material_ui/material_ui.dart';
 
// import 'days_stepper.dart';
 
// const _defaultDays = 7;
 
// class OrderSheet extends StatefulWidget {
//   const OrderSheet({super.key, required this.books});
 
//   final List<Book> books; 
 
//   @override
//   State<OrderSheet> createState() => _OrderSheetState();
// }
 
// class _OrderSheetState extends State<OrderSheet> {
//   final _locationController = TextEditingController();
//   PaymentMethod _payment = PaymentMethod.shamCash;

//   late final Map<int, int> _days = {
//     for (final book in widget.books) book.id: _defaultDays,
//   };
 
//   bool get _canConfirm => _locationController.text.trim().isNotEmpty;
 
//   @override
//   void dispose() {
//     _locationController.dispose();
//     super.dispose();
//   }
 
//   void _confirm() {
//     Navigator.pop(
//       context,
//       CartOrder(
//         orderDate: DateTime.now(),
//         location: _locationController.text.trim(),
//         payment: _payment,
//         items: [
//           for (final book in widget.books)
//             CartOrderItem(
//               bookId: book.id,
//               title: book.title,
//               days: _days[book.id]!,
//             ),
//         ],
//       ),
//     );
//   }
 
//   @override
//   Widget build(BuildContext context) {
//     final text = Theme.of(context).textTheme;
 
//     return Padding(
//       padding: EdgeInsets.fromLTRB(
//         16,
//         0,
//         16,
//         16 + MediaQuery.of(context).viewInsets.bottom,
//       ),
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('Confirm your order', style: text.titleLarge),
//             const SizedBox(height: 4),
//             Text(
//               'Choose how many days you want to keep each book. '
//               'The days start counting when you receive it.',
//               style: text.bodySmall,
//             ),
//             const SizedBox(height: 12),

//             for (final book in widget.books)
//               ListTile(
//                 contentPadding: EdgeInsets.zero,
//                 title: Text(book.title, maxLines: 1),
//                 subtitle: Text(book.author, maxLines: 1),
//                 trailing: DaysStepper(
//                   days: _days[book.id]!,
//                   onChanged: (value) => setState(() => _days[book.id] = value),
//                 ),
//               ),
//             const Divider(),
//             const SizedBox(height: 12),
 
//             //...................................................................LOCATION
//             TextField(
//               controller: _locationController,
//               onChanged: (_) => setState(() {}),
//               decoration: const InputDecoration(
//                 labelText: 'Location',
//                 prefixIcon: Icon(Icons.location_on_outlined),
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             const SizedBox(height: 16),
 
//             Text('Payment method', style: text.titleSmall),
//             const SizedBox(height: 8),
//             SegmentedButton<PaymentMethod>(
//               segments: const [
//                 ButtonSegment(
//                   value: PaymentMethod.cash,
//                   label: Text('Cash'),
//                   icon: Icon(Icons.payments_outlined),
//                 ),
//                 ButtonSegment(
//                   value: PaymentMethod.shamCash,
//                   label: Text('Sham Cash'),
//                   icon: Icon(Icons.credit_card),
//                 ),
//               ],
//               selected: {_payment},
//               onSelectionChanged: (s) => setState(() => _payment = s.first),
//             ),
//             const SizedBox(height: 24),

//             SizedBox(
//               width: double.infinity,
//               child: FilledButton(
//                 onPressed: _canConfirm ? _confirm : null,
//                 child: Text('Confirm borrow (${widget.books.length})'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
 