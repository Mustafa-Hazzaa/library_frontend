import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/enums.dart';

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

  Color _statusColor(Enum status) => switch (status) {
    OrderStatus s => s.color,
    ItemStatus s => s.color,
    _ => Colors.grey,
  };

  String _statusLabel(Enum status, BuildContext context) => switch (status) {
    OrderStatus s => s.label(context.l10n),
    ItemStatus s => s.label(context.l10n),
    _ => status.name,
  };

  Widget _buildDropdown({
    required BuildContext context,
    required String label,
    required IconData icon,
    required String? value,
    required List<Enum> statuses,
    required ValueChanged<String?> onChanged,
  }) {
    final active = value != null;
    final radius = BorderRadius.circular(10);

    return Expanded(
      child: DropdownButtonFormField<String?>(
        key: ValueKey(value),
        initialValue: value,
        isExpanded: true,
        isDense: true,
        borderRadius: radius,
        dropdownColor: const Color(0xFFFBFAF4),
        iconSize: 18,
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: active ? _accent : Colors.black54,
        ),
        decoration: InputDecoration(
          isDense: true,
          labelText: label,
          labelStyle: TextStyle(
            fontSize: 12,
            color: active ? _accent : Colors.black54,
          ),
          prefixIcon: Icon(
            icon,
            size: 16,
            color: active ? _accent : Colors.black45,
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 32,
            minHeight: 32,
          ),
          filled: true,
          fillColor: active ? const Color(0xFFEAF3EC) : Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),
          border: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: active
                ? const BorderSide(color: _accent)
                : BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: const BorderSide(color: _accent),
          ),
        ),
        items: [
          DropdownMenuItem<String?>(value: null, child: Text(context.l10n.all)),
          ...statuses.map(
            (status) => DropdownMenuItem<String?>(
              value: status.name,
              child: Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: _statusColor(status),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Text(
                      _statusLabel(status, context),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildDropdown(
          context: context,
          label: context.l10n.orderStatus,
          icon: Icons.receipt_long_outlined,
          value: orderStatus,
          statuses: OrderStatus.values,
          onChanged: onOrderStatusChanged,
        ),
        const SizedBox(width: 12),
        _buildDropdown(
          context: context,
          label: context.l10n.bookStatus,
          icon: Icons.menu_book_outlined,
          value: itemStatus,
          statuses: ItemStatus.values,
          onChanged: onItemStatusChanged,
        ),
      ],
    );
  }
}
