import 'package:library_frontend/features/cart/domain/entities/cart_order.dart';
import 'package:library_frontend/features/cart/presentation/providers/cart_provider.dart';
import 'package:library_frontend/features/orders/data/repositories/orders_repository_provider.dart';
import 'package:library_frontend/features/orders/domain/entities/create_order_item.dart';
import 'package:library_frontend/features/orders/presentation/providers/orders_provider.dart';
import 'package:library_frontend/features/profile/presentation/providers/profile_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
 
// Run: dart run build_runner build --delete-conflicting-outputs
// -> creates checkout_provider.g.dart (and `checkoutProvider`)
part 'checkout_provider.g.dart';
 
// TODO: set to false when the backend is ready.
// Same idea as ordersProvider and ProfileRepositoryImpl (they use dummy data).
const _useDummyData = true;
 
// This notifier holds no data (void), it only has ONE action: placeOrder.
@Riverpod(keepAlive: true)
class Checkout extends _$Checkout {
  @override
  void build() {}
 
  // Throws if the server fails: then nothing below it runs, so the user
  // is not charged and the cart stays as it is.
  Future<void> placeOrder(CartOrder order) async {
    // 1) Send the order to the backend.
    if (!_useDummyData) {
      final items = [
        for (final item in order.items)
          CreateOrderItem(bookId: item.bookId, borrowingDays: item.days),
      ];
      await ref.read(ordersRepositoryProvider).createOrder(items);
      ref.invalidate(ordersProvider); // reload the Orders tab
    }
 
    // 2) Wallet payment: take the money from the profile balance.
    if (order.payment == PaymentMethod.wallet) {
      ref.read(profileProvider.notifier).deductBalance(order.total);
    }
 
    // 3) The ordered books leave the cart.
    ref
        .read(cartProvider.notifier)
        .removeMany({for (final item in order.items) item.bookId});
  }
}
 