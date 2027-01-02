import 'package:flutter/foundation.dart';
import 'package:library_frontend/core/errors/app_error.dart';
import 'package:library_frontend/core/errors/app_exception.dart';
import 'package:library_frontend/core/errors/error_code.dart';
import 'package:library_frontend/features/cart/domain/entities/cart_order.dart';
import 'package:library_frontend/features/cart/presentation/providers/cart_provider.dart';
import 'package:library_frontend/features/orders/data/repositories/orders_repository_provider.dart';
import 'package:library_frontend/features/orders/domain/entities/create_order_item.dart';
import 'package:library_frontend/features/orders/presentation/providers/orders_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../profile/presentation/providers/profile_notifier.dart';
 
// Run: dart run build_runner build --delete-conflicting-outputs
// -> creates checkout_provider.g.dart (and `checkoutProvider`)
part 'checkout_provider.g.dart';
 
// This notifier holds no data (void), it only has ONE action: placeOrder.
@Riverpod(keepAlive: true)
class Checkout extends _$Checkout {
  @override
  void build() {}
 
  // Returns the error, or null on success. On error nothing is charged
  // and the cart stays as it is.
  Future<AppError?> placeOrder(CartOrder order) async {
    // 1) Send the order to the backend.
    try {
      final items = [
        for (final item in order.items)
          CreateOrderItem(bookId: item.bookId, borrowingDays: item.days),
      ];
      await ref.read(ordersRepositoryProvider).createOrder(
  items,
  address: order.location,
  paymentMethod: order.payment.name,
);
      ref.invalidate(orderControllerProvider); // reload the Orders tab
    } on AppException catch (e) {
      return AppError(e.code, e.message);
    } catch (e, stack) {
      debugPrint('Order error: $e\n$stack');
      return const AppError(ErrorCode.unknown);
    }

    // 2) Wallet payment: take the money from the profile balance.
    if (order.payment == PaymentMethod.wallet) {
      ref.read(profileProvider.notifier).deductBalance(order.total);
    }
 
    // 3) The ordered books leave the cart.
    ref
        .read(cartProvider.notifier)
        .removeMany({for (final item in order.items) item.bookId});

    return null;
  }
}
 