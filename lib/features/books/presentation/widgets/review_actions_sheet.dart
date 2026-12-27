import 'package:material_ui/material_ui.dart';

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
      parentContext: context,
    ),
  );
}

class _ReviewActionsSheet extends StatefulWidget {
  const _ReviewActionsSheet({
    required this.review,
    required this.currentUserId,
    required this.onDelete,
    required this.parentContext,
  });

  final Review review;
  final int? currentUserId;
  final Future<void> Function() onDelete;
  final BuildContext parentContext;

  @override
  State<_ReviewActionsSheet> createState() => _ReviewActionsSheetState();
}

class _ReviewActionsSheetState extends State<_ReviewActionsSheet> {
  bool _busy = false;
  String? _error;

  bool get _isMine =>
      widget.currentUserId != null &&
      widget.currentUserId == widget.review.userId;

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete your review?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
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
        _error = 'Could not delete the review. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final review = widget.review;

    return Material(
      color: colors.surface,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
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

              ListTile(
                leading: CircleAvatar(
                  child: Text(
                    review.userName.isNotEmpty
                        ? review.userName[0].toUpperCase()
                        : '?',
                  ),
                ),
                title: Text(
                  _isMine ? 'Your review' : 'Review by ${review.userName}',
                ),
                subtitle: Text(
                  review.comment ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const Divider(height: 1),

              if (_isMine)
                ListTile(
                  enabled: !_busy,
                  leading: Icon(Icons.delete_outline, color: colors.error),
                  title: Text(
                    'Delete review',
                    style: TextStyle(color: colors.error),
                  ),
                  trailing: _busy
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : null,
                  onTap: _delete,
                ),

              if (_error != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: Text(_error!, style: TextStyle(color: colors.error)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
