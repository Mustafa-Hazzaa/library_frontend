import 'package:material_ui/material_ui.dart';
 
import '../../domain/entities/book.dart';
 
enum PaymentMethod { cash, shamCash }
 
class OrderSheet extends StatefulWidget {
  const OrderSheet({super.key, required this.book});
 
  final Book book;
 
  @override
  State<OrderSheet> createState() => _OrderSheetState();
}
 
class _OrderSheetState extends State<OrderSheet> {
  final _locationController = TextEditingController();
  PaymentMethod _payment = PaymentMethod.cash;
  DateTime? _returnDate;
 
  bool get _canConfirm => _locationController.text.trim().isNotEmpty && _returnDate != null;
 
  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }
 
  Future<void> _pickReturnDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 7)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
    );
    if (picked != null) setState(() => _returnDate = picked);
  }
 
  @override
  Widget build(BuildContext context) {
    final book = widget.book;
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
            const SizedBox(height: 12),
 
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.menu_book),
              title: Text(book.title),
              subtitle: Text(book.author),
              trailing: Text('\$${book.price.toStringAsFixed(2)}'),
            ),

            const Divider(),
            const SizedBox(height: 12),
 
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
                  value: PaymentMethod.shamCash,
                  label: Text('Sham Cash'),
                  icon: Icon(Icons.credit_card),
                ),
              ],
              selected: {_payment},
              onSelectionChanged: (s) => setState(() => _payment = s.first),
            ),

            const SizedBox(height: 16),
 
            OutlinedButton.icon(
              onPressed: _pickReturnDate,
              icon: const Icon(Icons.event),
              label: Text(
                _returnDate == null
                    ? 'Choose return date'
                    : MaterialLocalizations.of(context)
                        .formatMediumDate(_returnDate!),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed:
                    _canConfirm ? () => Navigator.pop(context, true) : null,
                child: const Text('Confirm borrow'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 