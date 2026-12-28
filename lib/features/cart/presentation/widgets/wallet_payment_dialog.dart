import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/cart/domain/entities/wallet_check.dart';
import 'package:library_frontend/features/profile/presentation/providers/profile_notifier.dart';
import 'package:material_ui/material_ui.dart';
 
String _money(double value) => '\$${value.toStringAsFixed(2)}';

class WalletPaymentDialog extends ConsumerWidget {
  const WalletPaymentDialog({super.key, required this.total});
 
  final double total;
 
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
 
    return profile.when(
      loading: () => const AlertDialog(
        content: SizedBox(
          height: 64,
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (_, _) => AlertDialog(
        title: Text(context.l10n.lubabPay),
        content: Text(context.l10n.balanceReadingError),
        actions: [_closeButton(context, context.l10n.ok)],
      ),
      data: (p) {
        final check = WalletCheck(
        balance: p.balance ?? 0.0,
        total: total,
);
        return check.isEnough
            ? _enough(context, check)
            : _notEnough(context, check);
      },
    );
  }
 
  Widget _enough(BuildContext context, WalletCheck check) {
    return AlertDialog(
      title: Text(context.l10n.payLubab),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Line(context.l10n.balance, _money(check.balance)),
          _Line(context.l10n.orderTotal, _money(check.total)),
          const Divider(),
          _Line(context.l10n.afterPay, _money(check.remaining), bold: true),
        ],
      ),
      actions: [
        _closeButton(context, context.l10n.cancel),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(context.l10n.pay),
        ),
      ],
    );
  }
 
  Widget _notEnough(BuildContext context, WalletCheck check) {
    return AlertDialog(
      title: Text(context.l10n.imbalance),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Line(context.l10n.balance, _money(check.balance)),
          _Line(context.l10n.orderTotal, _money(check.total)),
          const Divider(),
          _Line(context.l10n.need, _money(check.missing), bold: true),
        ],
      ),
      actions: [_closeButton(context, context.l10n.ok)],
    );
  }
 
  Widget _closeButton(BuildContext context, String label) {
    return TextButton(
      onPressed: () => Navigator.pop(context, false),
      child: Text(label),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, {this.bold = false});
 
  final String label;
  final String value;
  final bool bold;
 
  @override
  Widget build(BuildContext context) {
    final style = bold ? const TextStyle(fontWeight: FontWeight.bold) : null;
 
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}
 