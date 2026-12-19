import 'package:library_frontend/features/books/presentation/widgets/report_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



import '../../domain/entities/review.dart';

Future<void> showReviewActions(BuildContext context, Review review) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _ReviewActionsSheet(review: review, parentContext: context),
  );
}

class _ReviewActionsSheet extends ConsumerStatefulWidget {
  const _ReviewActionsSheet({required this.review, required this.parentContext});

  final Review review;
  final BuildContext parentContext; // used to open the report sheet afterwards

  @override
  ConsumerState<_ReviewActionsSheet> createState() =>
      _ReviewActionsSheetState();
}

class _ReviewActionsSheetState extends ConsumerState<_ReviewActionsSheet> {
  bool _busy = false;
  String? _error;

  void _report() {
    Navigator.of(context).pop(); 
    showReportSheet(
      widget.parentContext,
      type: ReportTargetType.review,
      targetId: widget.review.id,
    );
  }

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
      await ref.read(destinationRepositoryProvider).deleteReview(widget.review.id);
      // Reload every list of reviews (carousel and reviews page).
      ref.invalidate(destinationReviewsProvider);
      if (mounted) Navigator.of(context).pop();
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

    final me = ref.watch(currentUserProvider);
    final isMine = me != null && me.id == review.author.id;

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
              // So the user knows which review the menu is about.
              ListTile(
                leading: UserAvatar(
                  name: review.author.name,
                  imageUrl: review.author.avatarUrl,
                ),
                title: Text(isMine ? 'Your review' : 'Review by ${review.author.name}'),
                subtitle: Text(
                  review.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Divider(height: 1),
              if (isMine)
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
                )
              else
                // You cannot report your own review, so Report is only here.
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: const Text('Report review'),
                  onTap: _report,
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