
import 'package:material_ui/material_ui.dart';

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

  static const orderStatuses = [
    'pending',
    'cancelled',
    'approved',
    'rejected',
    'failed',
    'completed',
    'active',
  ];

  static const itemStatuses = [
    'overdue',
    'returned',
    'borrowed',
  ];

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> statuses,
    required ValueChanged<String?> onChanged,
  }) {
    return Expanded(
      child: DropdownButtonFormField<String?>(
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        items: [
          const DropdownMenuItem<String?>(
            value: null,
            child: Text('All'),
          ),
          ...statuses.map(
            (status) => DropdownMenuItem<String?>(
              value: status,
              child: Text(
                status[0].toUpperCase() + status.substring(1),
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
          label: 'Order status',
          value: orderStatus,
          statuses: orderStatuses,
          onChanged: onOrderStatusChanged,
        ),
        const SizedBox(width: 12),
        _buildDropdown(
          label: 'Book status',
          value: itemStatus,
          statuses: itemStatuses,
          onChanged: onItemStatusChanged,
        ),
      ],
    );
  }
}
