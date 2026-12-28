import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:page_turn_animation/page_turn_animation.dart';

import '../../../../core/errors/app_error.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_code.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/order.dart';
import '../providers/orders_provider.dart';
import 'order_footer.dart';
import 'order_header.dart';
import 'order_items.dart';
import 'order_statistics.dart';

class OrderPage extends ConsumerWidget {
  const OrderPage({
    super.key,
    required this.index,
    required this.order,
    required this.pageController,
    required this.total,
    required this.onCancel,
  });

  final int index;
  final Order order;
  final PageTurnController pageController;
  final int total;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF4EDDC), Color(0xFFF8F3E7), Color(0xFFF1EBDD)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OrderHeader(order: order),
          OrderStatistics(order: order),
          Expanded(child: OrderItems(items: order.items)),
          OrderFooter(
            order: order,
            pageController: pageController,
            total: total,
            onCancel: onCancel,
          ),
        ],
      ),
    );
  }
}
