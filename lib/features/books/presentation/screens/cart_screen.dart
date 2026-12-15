import 'package:library_frontend/core/widgets/cart_book_list.dart';
import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:library_frontend/features/books/presentation/widgets/order_sheet.dart';
import 'package:material_ui/material_ui.dart';
 
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
 
  @override
  State<CartScreen> createState() => _CartScreenState();
}
 
class _CartScreenState extends State<CartScreen> {
  final List<Book> _cartBooks = [
    const Book(
      id: 7,
      title: 'Fourth Wing',
      description: 'description',
      availableCopies: 14,
      totalCopies: 20,
      genre: 'genre',
      author: 'Rebecca Yarros',
      price: 12.5,
    ),
    const Book(
      id: 8,
      title: 'Iron Flame',
      description: 'description',
      availableCopies: 14,
      totalCopies: 20,
      genre: 'genre',
      author: 'Rebecca Yarros',
      price: 14,
    ),
  ];
 
  
  Future<void> _openOrderSheet(Book book) async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => OrderSheet(book: book),
    );
 
    if (confirmed != true || !mounted) return;
 
    setState(() => _cartBooks.remove(book));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order sent, waiting for approval')),
    );
  }
 
  void _removeBook(Book book) {
    final int bookIndex = _cartBooks.indexOf(book);
 
    setState(() => _cartBooks.remove(book));
 
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Book removed'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => setState(() => _cartBooks.insert(bookIndex, book)),
        ),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    Widget mainContent = const Center(
      child: Text('No books in your cart yet, start adding some'),
    );
 
    if (_cartBooks.isNotEmpty) {
      mainContent = CartBookList(
        books: _cartBooks,
        onRemoveBook: _removeBook,
        onOrderBook: _openOrderSheet,
      );
    }

    //final Icon cartIcon = Icon(Icons.shopping_cart);
 
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: mainContent,
      ),
    );
  }
}