import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';

enum NotificationFilter { all, unread, read }

class NotificationsFilter extends StatelessWidget {
  const NotificationsFilter({
    super.key,
    required this.selected,
    required this.counts,
    required this.onChanged,
  });

  final NotificationFilter selected;
  final Map<NotificationFilter, int> counts;
  final ValueChanged<NotificationFilter> onChanged;

  String _label(BuildContext context, NotificationFilter filter) =>
      switch (filter) {
        NotificationFilter.all => context.l10n.all,
        NotificationFilter.unread => context.l10n.unread,
        NotificationFilter.read => context.l10n.read,
      };

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Row(
        children: [
          for (final filter in NotificationFilter.values)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(filter),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: filter == selected ? cs.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${_label(context, filter)} (${counts[filter] ?? 0})',
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: filter == selected
                          ? cs.onPrimary
                          : cs.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
