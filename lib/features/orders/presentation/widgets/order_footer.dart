import 'package:material_ui/material_ui.dart';
import 'package:page_turn_animation/page_turn_animation.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/order.dart';
import 'bill_stamp.dart';

class OrderFooter extends StatelessWidget {
  const OrderFooter({
    super.key,
    required this.order,
    required this.pageController,
    required this.total,
    required this.onCancel,
  });

  final Order order;
  final PageTurnController pageController;
  final int total;
  final VoidCallback onCancel;

  static const _muted = Color(0xFF817967);
  static const _green = Color(0xFF557B59);
  static const _paper = Color(0xFFF0E8D6);
  static const _binder = Color(0xFF202923);
  static const _accent = Color(0xFF4F7A5A);
  static const _line = Color(0xFFD8C9AE);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    late final orderStatus = OrderStatus.values.firstWhere(
      (e) => e.name == order.status.toLowerCase(),
      orElse: () => OrderStatus.pending,
    );
    final isPending = orderStatus == OrderStatus.pending;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: _paper,
        border: Border(
          top: BorderSide(color: Color(0xFFDED2BC)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: BillStamp(
                          status: orderStatus,
                          width: 155,
                          angle: -12,
                        ),
                      ),

                      if (isPending)
                        TextButton.icon(
                          onPressed: onCancel,
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red.shade700,
                            visualDensity: VisualDensity.compact,
                          ),
                          icon: const Icon(
                            Icons.cancel_outlined,
                            size: 16,
                          ),
                          label:  Text(context.l10n.cancelOrder),
                        ),
                    ],
                  ),
                ),

                Container(
                  width: 1,
                  height: 95,
                  color: _line,
                ),

                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        context.l10n.totalAmount,
                        style: const TextStyle(
                          color: _muted,
                          fontSize: 13,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: order.isPaid
                                  ? const Color(0xFFE0EBDD)
                                  : const Color(0xFFF4DEDA),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  order.isPaid
                                      ? Icons.check_circle_outline
                                      : Icons.money_off_rounded,
                                  size: 14,
                                  color: order.isPaid
                                      ? _green
                                      : Colors.red.shade700,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  order.isPaid ? context.l10n.paymentStatusPaid : context.l10n.paymentStatusUnpaid,
                                  style: text.bodySmall?.copyWith(
                                    color: order.isPaid
                                        ? _green
                                        : Colors.red.shade700,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              '\$${order.totalAmount.toStringAsFixed(2)}',
                              style: text.headlineMedium?.copyWith(
                                color: _green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Icon(
                            Icons.account_balance_wallet_outlined,
                            size: 16,
                            color: _muted,
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              order.paymentMethod,
                              textAlign: TextAlign.end,
                              style: text.bodySmall?.copyWith(
                                color: _muted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),
                      const Divider(
                        color: _line,
                        height: 1,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        context.l10n.thanks,
                        textAlign: TextAlign.end,
                        style: text.bodySmall?.copyWith(
                          color: _muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          _buildFooter(total),
        ],
      ),
    );
  }

  Widget _buildFooter(int total) {
    return ListenableBuilder(
      listenable: pageController,
      builder: (context, child) {
        final empty = total == 0;
        final page = !empty && pageController.isAttached
            ? pageController.page
            : 0;

        return Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: Color(0x14000000)),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: !empty &&
                        pageController.isAttached &&
                        pageController.hasPreviousPage
                    ? pageController.previousPage
                    : null,
                icon: const Icon(Icons.chevron_left_rounded),
                color: _accent,
                disabledColor: Colors.black26,
              ),
              Text(
                '${empty ? 0 : page + 1} / $total',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _binder,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: !empty &&
                        pageController.isAttached &&
                        pageController.hasNextPage
                    ? pageController.nextPage
                    : null,
                icon: const Icon(Icons.chevron_right_rounded),
                color: _accent,
                disabledColor: Colors.black26,
              ),
            ],
          ),
        );
      },
    );
  }
}