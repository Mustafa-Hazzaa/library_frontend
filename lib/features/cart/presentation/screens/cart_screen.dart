import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:library_frontend/features/cart/domain/entities/cart_order.dart';
import 'package:library_frontend/features/cart/presentation/providers/cart_provider.dart';
import 'package:library_frontend/features/cart/presentation/providers/checkout_provider.dart';
import 'package:library_frontend/features/cart/presentation/widgets/cart_book_list.dart';
import 'package:library_frontend/features/cart/presentation/widgets/order_sheet.dart';
import 'package:library_frontend/features/cart/presentation/widgets/wallet_payment_dialog.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/widgets/l10n.dart';
 

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});
 
  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}
 
class _CartScreenState extends ConsumerState<CartScreen> {
  bool _selecting = false;
  final Set<int> _selectedIds = {};
 
  void _toggleSelecting() {
    setState(() {
      _selecting = !_selecting;
      _selectedIds.clear();
    });
  }
 
  void _toggleBook(Book book) {
    setState(() {
      if (_selectedIds.contains(book.id)) {
        _selectedIds.remove(book.id);
      } else {
        _selectedIds.add(book.id);
      }
    });
  }
 
  void _toggleAll(List<Book> books) {
    setState(() {
      final allTicked = _selectedIds.length == books.length;
      _selectedIds.clear();
      if (!allTicked) _selectedIds.addAll(books.map((b) => b.id));
    });
  }
 
  void _removeBook(Book book) {
    final cart = ref.read(cartProvider.notifier);
    final index = ref.read(cartProvider).indexWhere((b) => b.id == book.id);
 
    cart.remove(book);
 
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: Text(context.l10n.bookRemoved),
        action: SnackBarAction(
          label: context.l10n.undo,
          onPressed: () => cart.insertAt(index, book),
        ),
      ),
    );
  }
 

  Future<void> _order(List<Book> books) async {
    final order = await showModalBottomSheet<CartOrder>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => OrderSheet(books: books),
    );
    if (order == null || !mounted) return;
 
    if (order.payment == PaymentMethod.wallet) {
      final agreed = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => WalletPaymentDialog(total: order.total),
      );
      if (agreed != true || !mounted) return;
    }

    try {
      await ref.read(checkoutProvider.notifier).placeOrder(order);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.orderFailedMessage)),
      );
      return;
    }
 
 
    if (!mounted) return;
 
    setState(() {
      _selecting = false;
      _selectedIds.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.orderSentMessage),
        action: SnackBarAction(
          label: context.l10n.view,
          onPressed: () => context.go('/orders'),
        ),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    // watch = rebuild this screen every time the cart changes
    final books = ref.watch(cartProvider);
    final selectedBooks =
        books.where((b) => _selectedIds.contains(b.id)).toList();
 
    Widget mainContent = Center(
      child: Text(context.l10n.emptyCartMessage),
    );
 
    if (books.isNotEmpty) {
      mainContent = Column(
        children: [
          if (_selecting)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(context.l10n.selectAll(books.length)),
              value: _selectedIds.length == books.length,
              onChanged: (_) => _toggleAll(books),
            ),
          Expanded(
            child: CartBookList(
              books: books,
              selecting: _selecting,
              selectedIds: _selectedIds,
              onRemoveBook: _removeBook,
              onOrderBook: (book) => _order([book]),
              onToggleBook: _toggleBook,
            ),
          ),
        ],
      );
    }
 
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.cart),
        actions: [
          if (books.isNotEmpty)
            TextButton(
              onPressed: _toggleSelecting,
              child: Text(_selecting ? context.l10n.cancel : context.l10n.select),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: mainContent,
      ),
      bottomNavigationBar: _selecting
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: FilledButton(
                  onPressed:
                      selectedBooks.isEmpty ? null : () => _order(selectedBooks),
                  child: Text(context.l10n.orderSelected(selectedBooks.length)),
                ),
              ),
            )
          : null,
    );
  }
}
 