import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:library_frontend/features/cart/domain/entities/cart_order.dart';
import 'package:material_ui/material_ui.dart';
 
import 'days_stepper.dart';
 
const _defaultDays = 7;
 
class OrderSheet extends StatefulWidget {
  const OrderSheet({super.key, required this.books});
 
  final List<Book> books;
 
  @override
  State<OrderSheet> createState() => _OrderSheetState();
}
 
class _OrderSheetState extends State<OrderSheet> {
  final _locationController = TextEditingController();
  PaymentMethod _payment = PaymentMethod.cash;
 
  late final Map<int, int> _days = {
    for (final book in widget.books) book.id: _defaultDays,
  };
 
  bool get _canConfirm => _locationController.text.trim().isNotEmpty;

  double get _total => widget.books.fold<double>(
        0,
        (sum, book) => sum + _days[book.id]! * book.price,
      );
 
  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }
 
  void _confirm() {
    Navigator.pop(
      context,
      CartOrder(
        orderDate: DateTime.now(),
        location: _locationController.text.trim(),
        payment: _payment,
        items: [
          for (final book in widget.books)
            CartOrderItem(
              bookId: book.id,
              title: book.title,
              days: _days[book.id]!,
              pricePerDay: book.price,
            ),
        ],
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
 
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Confirm your order', style: text.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Choose how many days you want to keep each book. '
              'The days start counting when you receive it.',
              style: text.bodySmall,
            ),
            const SizedBox(height: 12),
 
            for (final book in widget.books)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(book.title, maxLines: 1),
                subtitle: Text(book.author, maxLines: 1),
                trailing: DaysStepper(
                  days: _days[book.id]!,
                  onChanged: (value) => setState(() => _days[book.id] = value),
                ),
              ),
            const Divider(),
            const SizedBox(height: 12),
 
            //...................................................................LOCATION
            TextField(
              controller: _locationController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Location',
                prefixIcon: Icon(Icons.location_on_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
 
            Text('Payment method', style: text.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<PaymentMethod>(
              segments: const [
                ButtonSegment(
                  value: PaymentMethod.cash,
                  label: Text('Cash'),
                  icon: Icon(Icons.payments_outlined),
                ),
                ButtonSegment(
                  value: PaymentMethod.wallet,
                  label: Text('Lubab Pay'),
                  icon: Icon(Icons.account_balance_wallet_outlined),
                ),
              ],
              selected: {_payment},
              onSelectionChanged: (s) => setState(() => _payment = s.first),
            ),
            if (_payment == PaymentMethod.wallet)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Your wallet balance is checked in the next step.',
                  style: text.bodySmall,
                ),
              ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: text.titleMedium),
                Text('\$${_total.toStringAsFixed(2)}', style: text.titleMedium),
              ],
            ),
            const SizedBox(height: 16),
 
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _canConfirm ? _confirm : null,
                child: Text('Confirm borrow (${widget.books.length})'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 