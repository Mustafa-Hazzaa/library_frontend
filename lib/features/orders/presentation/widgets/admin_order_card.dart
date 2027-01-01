import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/admin_order.dart';

class AdminOrderCard extends StatelessWidget {
  const AdminOrderCard({
    super.key,
    required this.order,
    required this.busy,
    this.onApprove,
    this.onReject,
    this.onShip,
    this.onDeliver,
  });

  final AdminOrder order;
  final bool busy;

  
  final VoidCallback? onApprove;
  final VoidCallback? onReject;

  final VoidCallback? onShip;
  final VoidCallback? onDeliver;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();

    final hasName = order.userName != null && order.userName!.trim().isNotEmpty;
    final name = hasName ? order.userName!.trim() : l10n.adminOrderUser(order.userId);
    final initial = hasName ? name[0].toUpperCase() : '#';

    final ordered = order.orderedAt;
    final subtitle = [
      '#${order.id}',
      if (ordered != null) DateFormat.MMMd(locale).add_Hm().format(ordered),
    ].join(' · ');

    final (statusLabel, statusColor) = switch (order.status) {
      'pending' => (l10n.billStatusPending, const Color(0xFF8A5200)),
      'approved' => (l10n.billStatusApproved, const Color(0xFF1E6B45)),
      'active' => (l10n.billStatusActive, const Color(0xFF1E6B45)),
      'completed' => (l10n.billStatusCompleted, const Color(0xFF1E6B45)),
      'rejected' => (l10n.billStatusRejected, scheme.error),
      'cancelled' => (l10n.billStatusCancelled, scheme.onSurfaceVariant),
      'failed' => (l10n.billStatusFailed, scheme.error),
      _ => (order.status, scheme.onSurfaceVariant),
    };

    final address = order.address?.trim() ?? '';
    final showActions = onApprove != null && onReject != null;

        final deliveryLabel = switch (order.deliveryStatus) {
      'pending' => l10n.adminDeliveryPending,
      'preparing' => l10n.adminDeliveryPreparing,
      'shipped' => l10n.adminDeliveryShipped,
      'delivered' => l10n.adminDeliveryDelivered,
      _ => null,
    };
    final showDelivery = deliveryLabel != null &&
        order.status != 'pending' &&
        order.status != 'rejected' &&
        order.status != 'cancelled';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                child: Text(
                  initial,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  border: Border.all(color: statusColor, width: 1.5),
                ),
                child: Text(
                  statusLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(
            height: 1,
            color: scheme.outlineVariant.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 6),
          for (final item in order.items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.bookTitle} · ${item.days} ${l10n.days(item.days)}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    '\$${item.subtotal.toStringAsFixed(2)}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          if (address.isNotEmpty) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    address,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.totalAmount,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              Text(
                '\$${order.totalAmount.toStringAsFixed(2)}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

                    if (showDelivery) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.local_shipping_outlined,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Text(deliveryLabel, style: theme.textTheme.bodyMedium),
                const Spacer(),
               if (onShip != null)
                  FilledButton.icon(
                    onPressed: busy ? null : onShip,
                    icon: const Icon(
                      Icons.local_shipping_outlined,
                      size: 18,
                    ),
                    label: Text(l10n.adminOrderShip),
                    style: FilledButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      shape: const StadiumBorder(),
                    ),
                  ),
                if (onDeliver != null)
                  FilledButton(
                    onPressed: busy ? null : onDeliver,
                    style: FilledButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: const Color(0xFF1E6B45),
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                    ),
                    child: Text(l10n.adminOrderDeliver),
                  ),
              ],
            ),
          ],

          if (showActions) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: busy ? null : onReject,
                    icon: const Icon(Icons.close_rounded, size: 18),
                    label: Text(l10n.adminOrderReject),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: scheme.error,
                      side: BorderSide(color: scheme.error),
                      shape: const StadiumBorder(),
                      minimumSize: const Size.fromHeight(42),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: busy ? null : onApprove,
                    icon: busy
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.check_rounded, size: 18),
                    label: Text(l10n.adminOrderApprove),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF1E6B45),
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      minimumSize: const Size.fromHeight(42),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}