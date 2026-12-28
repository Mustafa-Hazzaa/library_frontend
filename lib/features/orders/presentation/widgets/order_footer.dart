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
  static const _danger = Color(0xFFB5453C);

  OrderStatus get _status => OrderStatus.values.firstWhere(
    (e) => e.name == order.status.toLowerCase(),
    orElse: () => OrderStatus.pending,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: const BoxDecoration(
        color: _paper,
        border: Border(top: BorderSide(color: _line)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSummary(context),
          if (_status == OrderStatus.pending) ...[
            const SizedBox(height: 8),
            _buildTearLine(),
            _buildCancelButton(context),
          ] else
            const SizedBox(height: 2),
          _buildNavigation(),
        ],
      ),
    );
  }

  Widget _buildSummary(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: BillStamp(status: _status, width: 100, angle: -12),
            ),
          ),
          Container(width: 1, height: 65, color: _line),
          Expanded(flex: 2, child: _buildAmount(context)),
        ],
      ),
    );
  }

  Widget _buildAmount(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
              Text(
                context.l10n.totalAmount,
                style: const TextStyle(
                  color: _muted,
                  fontSize: 12,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '\$${order.totalAmount.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: _green,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
          const SizedBox(height: 2),
          _buildPaymentStatus(context),
           if (_status != OrderStatus.pending) ...[
          Divider(color: _line),
          Text(
            context.l10n.thanks,
            style: const TextStyle(color: _muted, fontSize: 10),
          ),
          ],
        ],
      ),
    );
  }

  Widget _buildTearLine() {
    return Row(
      children: List.generate(
        20,
        (index) => Expanded(
          child: Container(
            height: 1.5,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            color: _line,
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentStatus(BuildContext context) {
    final color = order.isPaid ? _green : _danger;

    return Wrap(
      alignment: WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: order.isPaid
                ? const Color(0xFFE0EBDD)
                : const Color(0xFFF4DEDA),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                order.isPaid
                    ? Icons.check_circle_outline
                    : Icons.money_off_rounded,
                size: 12,
                color: color,
              ),
              const SizedBox(width: 3),
              Text(
                order.isPaid
                    ? context.l10n.paymentStatusPaid
                    : context.l10n.paymentStatusUnpaid,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.account_balance_wallet_outlined,
          size: 12,
          color: _muted,
        ),
        Text(
          order.paymentMethod,
          style: const TextStyle(color: _muted, fontSize: 10),
        ),
      ],
    );
  }

Widget _buildCancelButton(BuildContext context) {
  return SizedBox(
    height: 24,
    width: double.infinity,
    child: TextButton.icon(
      onPressed: () => _confirmCancel(context),
      style: TextButton.styleFrom(
        foregroundColor: _danger,
        backgroundColor: Colors.transparent,
        overlayColor: _danger.withValues(alpha: 0.15),
        minimumSize: const Size.fromHeight(32),
        padding: const EdgeInsets.symmetric(vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: const Icon(
        Icons.cancel_outlined,
        size: 16,
      ),
      label: Text(
        context.l10n.cancelOrder,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

  Future<void> _confirmCancel(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.cancelOrderTitle),
        content: Text(context.l10n.cancelOrderConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.goBack),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: _danger),
            child: Text(context.l10n.cancelOrder),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      onCancel();
    }
  }

  Widget _buildNavigation() {
    return ListenableBuilder(
      listenable: pageController,
      builder: (context, child) {
        final attached = pageController.isAttached;
        final page = attached && total > 0 ? pageController.page + 1 : 0;

        return Container(
          height: 28,
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: _line)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                visualDensity: VisualDensity.compact,
                onPressed: attached && pageController.hasPreviousPage
                    ? pageController.previousPage
                    : null,
                icon: const Icon(Icons.chevron_left_rounded),
                iconSize: 20,
                color: _accent,
                disabledColor: Colors.black26,
              ),
              Text(
                '$page / $total',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: _binder,
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                visualDensity: VisualDensity.compact,
                onPressed: attached && pageController.hasNextPage
                    ? pageController.nextPage
                    : null,
                icon: const Icon(Icons.chevron_right_rounded),
                iconSize: 20,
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
