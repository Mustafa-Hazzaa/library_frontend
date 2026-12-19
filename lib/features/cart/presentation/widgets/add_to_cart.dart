import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';
 
import 'package:library__frontend/features/cart/presentation/providers/cart_provider.dart';

void addToCart(BuildContext context, WidgetRef ref, Book book) {
  final cart = ref.read(cartProvider.notifier);
  final String message;
 
  if (!book.available) {
    message = 'This book is not available right now';
  } else if (cart.contains(book)) {
    message = 'Already in your cart';
  } else {
    cart.add(book);
    message = 'Added to cart';
  }
 
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(content: Text(message)));
}
 