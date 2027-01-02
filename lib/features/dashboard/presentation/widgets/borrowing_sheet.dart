import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../data/dashboard_providers.dart';
import '../../domain/entities/borrow_record.dart';
import '../providers/dashboard_notifier.dart';

Future<void> showBorrowingSheet(BuildContext context, BorrowRecord record) {
  return showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => _BorrowingSheet(record: record),
);

}

class _BorrowingSheet extends ConsumerStatefulWidget {
  const _BorrowingSheet({required this.record});

  final BorrowRecord record;

  @override
  ConsumerState<_BorrowingSheet> createState() => _BorrowingSheetState();
}

class _BorrowingSheetState extends ConsumerState<_BorrowingSheet> {
  bool _busy = false;

  static const _returnable = {'borrowed', 'overdue'};

  Future<void> _return() async {
    final l10n = context.l10n;
    final record = widget.record;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.borrowReturn),
        content: Text(dialogContext.l10n.borrowReturnConfirm(record.bookTitle)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(dialogContext.l10n.bookFormCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(dialogContext.l10n.walletConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);

    try {
      await ref.read(dashboardRepositoryProvider).returnBorrowing(record.id);
      ref.invalidate(rangeBorrowingsProvider);
      ref.invalidate(listBorrowingsProvider);

      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.borrowReturnedMsg)),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.adminOrderFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    final record = widget.record;

    String date(DateTime d) => DateFormat.yMMMd(locale).format(d);

    Widget line(IconData icon, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 18, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );

    final canReturn = _returnable.contains(record.status);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            record.bookTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          if (record.userName != null && record.userName!.isNotEmpty)
            line(Icons.person_outline_rounded, record.userName!),
          if (record.borrowedAt != null)
            line(Icons.event_available_outlined, date(record.borrowedAt!)),
          if (record.dueAt != null)
            line(Icons.event_busy_outlined, l10n.billDue(date(record.dueAt!))),
          line(
            Icons.timer_outlined,
            '${record.days} ${l10n.days(record.days)}',
          ),
          line(
            Icons.payments_outlined,
            '\$${record.subtotal.toStringAsFixed(2)}',
          ),
          if (canReturn) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                onPressed: _busy ? null : _return,
                icon: _busy
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.assignment_return_outlined),
                label: Text(l10n.borrowReturn),
                style: FilledButton.styleFrom(
                  backgroundColor: scheme.tertiary,
                  foregroundColor: scheme.onTertiary,
                  shape: const StadiumBorder(),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}