import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/app_notification.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final unread = !notification.isRead;
    final locale = Localizations.localeOf(context).toString();
    final createdAt = notification.createdAt?.toLocal();
    final date = createdAt == null
        ? null
        : DateFormat.MMMd(locale).add_jm().format(createdAt);
    final message = notification.message;

    return Material(
      color: unread ? const Color(0xFFFBF7E9) : const Color(0xFFF4F1E6),
      elevation: unread ? 3 : 0.5,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: unread ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: unread ? cs.tertiary : cs.outlineVariant,
                child: Icon(
                  unread
                      ? Icons.mark_email_unread_outlined
                      : Icons.drafts_outlined,
                  size: 20,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title ?? context.l10n.notifications,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 16,
                        color: unread ? cs.onSurface : cs.onSurfaceVariant,
                      ),
                    ),
                    if (message != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        message,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: unread ? cs.onSurface : cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (date != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        date,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
