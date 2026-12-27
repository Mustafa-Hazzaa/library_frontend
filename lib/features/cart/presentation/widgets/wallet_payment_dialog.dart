import 'package:flutter_riverpod/flutter_riverpod.dart';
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
        title: const Text('Lubab Pay'),
        content: const Text('We could not read your balance. Try again.'),
        actions: [_closeButton(context, 'OK')],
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
      title: const Text('Pay with Lubab Pay?'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Line('Your balance', _money(check.balance)),
          _Line('Order total', _money(check.total)),
          const Divider(),
          _Line('Balance after paying', _money(check.remaining), bold: true),
        ],
      ),
      actions: [
        _closeButton(context, 'Cancel'),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Pay'),
        ),
      ],
    );
  }
 
  Widget _notEnough(BuildContext context, WalletCheck check) {
    return AlertDialog(
      title: const Text('Not enough balance'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Line('Your balance', _money(check.balance)),
          _Line('Order total', _money(check.total)),
          const Divider(),
          _Line('You need', _money(check.missing), bold: true),
        ],
      ),
      actions: [_closeButton(context, 'OK')],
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
 