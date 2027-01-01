import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../../dashboard/presentation/providers/dashboard_notifier.dart';
import '../../data/admin_orders_providers.dart';
import '../../domain/entities/admin_order.dart';
import '../providers/admin_orders_notifier.dart';
import '../widgets/admin_order_card.dart';

class AdminOrdersScreen extends ConsumerStatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  ConsumerState<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends ConsumerState<AdminOrdersScreen> {
  final Set<int> _busy = {};

  Future<void> _decide(AdminOrder order, {required bool approve}) async {
    if (_busy.contains(order.id)) return;

    final l10n = context.l10n;
    setState(() => _busy.add(order.id));

    try {
      final repository = ref.read(adminOrdersRepositoryProvider);
      if (approve) {
        await repository.approve(order.id);
      } else {
        await repository.reject(order.id);
      }

      ref.invalidate(adminOrdersProvider);
      ref.invalidate(rangeBorrowingsProvider);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            approve ? l10n.adminOrderApprovedMsg : l10n.adminOrderRejectedMsg,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.adminOrderFailed)),
      );
    } finally {
      if (mounted) setState(() => _busy.remove(order.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tab = ref.watch(adminOrderTabProvider);
    final ordersAsync = ref.watch(adminOrdersProvider(tab));

    final pendingCount = ref
        .watch(adminOrdersProvider(AdminOrderTab.pending))
        .asData
        ?.value
        .length;

    final pendingLabel = (pendingCount == null || pendingCount == 0)
        ? l10n.billStatusPending
        : '${l10n.billStatusPending} ($pendingCount)';

    Future<void> reload() async {
      ref.invalidate(adminOrdersProvider(tab));
      await ref.read(adminOrdersProvider(tab).future);
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<AdminOrderTab>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: AdminOrderTab.pending,
                  label: Text(pendingLabel),
                ),
                ButtonSegment(
                  value: AdminOrderTab.approved,
                  label: Text(l10n.billStatusApproved),
                ),
                ButtonSegment(
                  value: AdminOrderTab.rejected,
                  label: Text(l10n.billStatusRejected),
                ),
              ],
              selected: {tab},
              onSelectionChanged: (s) =>
                  ref.read(adminOrderTabProvider.notifier).set(s.first),
            ),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: reload,
            child: ordersAsync.when(
              loading: () => ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 160),
                  Center(child: CircularProgressIndicator()),
                ],
              ),
              error: (_, _) => ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 140),
                  Center(
                    child: FilledButton(
                      onPressed: () => ref.invalidate(adminOrdersProvider(tab)),
                      child: Text(l10n.retry),
                    ),
                  ),
                ],
              ),
              data: (orders) {
                if (orders.isEmpty) {
                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: 140),
                      Center(child: Text(l10n.adminOrdersEmpty)),
                    ],
                  );
                }

                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
                  itemCount: orders.length,
                  itemBuilder: (_, i) {
                    final order = orders[i];
                    final isPending = order.status == 'pending';

                    return AdminOrderCard(
                      order: order,
                      busy: _busy.contains(order.id),
                      onApprove: isPending
                          ? () => _decide(order, approve: true)
                          : null,
                      onReject: isPending
                          ? () => _decide(order, approve: false)
                          : null,
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}