import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/enums.dart';
import '../../../../l10n/generated/app_localizations.dart';

class OrdersFilter extends StatelessWidget {
  final String? orderStatus;
  final String? itemStatus;

  final ValueChanged<String?> onOrderStatusChanged;
  final ValueChanged<String?> onItemStatusChanged;

  const OrdersFilter({
    super.key,
    required this.orderStatus,
    required this.itemStatus,
    required this.onOrderStatusChanged,
    required this.onItemStatusChanged,
  });

  static const _accent = Color(0xFF4F7A5A);

  Widget _statusRow(String text, {Color? dot}) {
    return Row(
      children: [
        if (dot != null) ...[
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
        ],
        Flexible(child: Text(text, overflow: TextOverflow.ellipsis)),
      ],
    );
  }

  Color _statusColor(Enum status) {
    return switch (status) {
      OrderStatus s => s.color,
      ItemStatus s => s.color,
      _ => Colors.grey,
    };
  }

  String _statusLabel(Enum status, AppLocalizations l10n) {
    return switch (status) {
      OrderStatus s => s.label(l10n),
      ItemStatus s => s.label(l10n),
      _ => status.name,
    };
  }

  Widget _buildDropdown({
    required String label,
    required IconData icon,
    required String? value,
    required List<Enum> statuses,
    required ValueChanged<String?> onChanged,
    required AppLocalizations l10n,
  }) {
    final active = value != null;
    final radius = BorderRadius.circular(16);

    return Expanded(
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: active ? const Color(0x334F7A5A) : const Color(0x1F000000),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: DropdownButtonFormField<String?>(
          key: ValueKey(value),
          initialValue: value,
          isExpanded: true,
          borderRadius: radius,
          dropdownColor: const Color(0xFFFBFAF4),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: active ? _accent : Colors.black54,
          ),
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(
              color: active ? _accent : Colors.black54,
              fontWeight: FontWeight.w500,
            ),
            floatingLabelStyle: const TextStyle(
              color: _accent,
              fontWeight: FontWeight.w600,
            ),
            prefixIcon: Icon(
              icon,
              size: 20,
              color: active ? _accent : Colors.black45,
            ),
            filled: true,
            fillColor: active ? const Color(0xFFEAF3EC) : Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: active
                  ? const BorderSide(color: _accent, width: 1.5)
                  : BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: const BorderSide(color: _accent, width: 1.5),
            ),
          ),
          items: [
            DropdownMenuItem<String?>(value: null, child: _statusRow(l10n.all)),
            ...statuses.map(
              (status) => DropdownMenuItem<String?>(
                value: status.name,
                child: _statusRow(
                  _statusLabel(status, l10n),
                  dot: _statusColor(status),
                ),
              ),
            ),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }

 @override
Widget build(BuildContext context) {
  final l10n = context.l10n;

  return Row(
    children: [
      _buildDropdown(
        label: l10n.orderStatus,
        icon: Icons.receipt_long_outlined,
        value: orderStatus,
        statuses: OrderStatus.values,
        onChanged: onOrderStatusChanged,
        l10n: l10n,
      ),
      const SizedBox(width: 12),
      _buildDropdown(
        label: l10n.bookStatus,
        icon: Icons.menu_book_outlined,
        value: itemStatus,
        statuses: ItemStatus.values,
        onChanged: onItemStatusChanged,
        l10n: l10n,
      ),
    ],
  );
}
}