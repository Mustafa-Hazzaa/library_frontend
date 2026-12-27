import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../domain/entities/review.dart';

Future<void> showReviewActions(
  BuildContext context,
  Review review, {
  required int? currentUserId,
  required Future<void> Function() onDelete,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _ReviewActionsSheet(
      review: review,
      currentUserId: currentUserId,
      onDelete: onDelete,
    ),
  );
}

class _ReviewActionsSheet extends StatefulWidget {
  const _ReviewActionsSheet({
    required this.review,
    required this.currentUserId,
    required this.onDelete,
  });

  final Review review;
  final int? currentUserId;
  final Future<void> Function() onDelete;

  @override
  State<_ReviewActionsSheet> createState() =>
      _ReviewActionsSheetState();
}

class _ReviewActionsSheetState
    extends State<_ReviewActionsSheet> {
  bool _busy = false;
  String? _error;

  bool get _isMine =>
      widget.currentUserId != null &&
      widget.currentUserId == widget.review.userId;

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final colors = Theme.of(dialogContext).colorScheme;
        final l10n = dialogContext.l10n;

        return Dialog(
          backgroundColor: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: colors.errorContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: colors.onErrorContainer,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.deleteReviewConfirmTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(dialogContext)
                      .textTheme
                      .titleLarge
                      ?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.deleteReviewConfirmMessage,
                  textAlign: TextAlign.center,
                  style: Theme.of(dialogContext)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () =>
                            Navigator.of(dialogContext).pop(false),
                        child: Text(l10n.cancelReviewDelete),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.error,
                          foregroundColor: colors.onError,
                        ),
                        onPressed: () =>
                            Navigator.of(dialogContext).pop(true),
                        child: Text(l10n.delete),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await widget.onDelete();

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _busy = false;
        _error = context.l10n.deleteReviewFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Material(
      color: colors.surface,
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(28),
      ),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.onSurface.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 8),
              if (_isMine)
                ListTile(
                  enabled: !_busy,
                  leading: Icon(
                    Icons.delete_outline,
                    color: colors.error,
                  ),
                  title: Text(
                    l10n.deleteReview,
                    style: TextStyle(color: colors.error),
                  ),
                  trailing: _busy
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : null,
                  onTap: _delete,
                ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    16, 4, 16, 8,
                  ),
                  child: Text(
                    _error!,
                    style: TextStyle(color: colors.error),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}