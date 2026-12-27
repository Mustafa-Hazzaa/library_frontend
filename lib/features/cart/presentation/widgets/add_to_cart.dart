import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/cart_provider.dart' show cartProvider;
 

void addToCart(BuildContext context, WidgetRef ref, Book book) {
  final cart = ref.read(cartProvider.notifier);
  final String message;
 
  if (!book.available) {
    message = context.l10n.unavailableMessage;
  } else if (cart.contains(book)) {
    message = context.l10n.thereMessage;
  } else {
    cart.add(book);
    message = context.l10n.addedMessage;
  }
 
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(content: Text(message)));
}
 