import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';

class ReviewInput {
  final int rating;
  final String comment;

  const ReviewInput({required this.rating, required this.comment});
}

Future<ReviewInput?> openWriteReviewSheet(BuildContext context) {
  return showModalBottomSheet<ReviewInput>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => const WriteReviewSheet(),
  );
}

class WriteReviewSheet extends StatefulWidget {
  const WriteReviewSheet({super.key});

  @override
  State<WriteReviewSheet> createState() => _WriteReviewSheetState();
}

class _WriteReviewSheetState extends State<WriteReviewSheet> {
  final _commentController = TextEditingController();

  int _rating = 0;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submit() {
    final comment = _commentController.text.trim();

    if (_rating == 0) return;

    Navigator.of(context).pop(ReviewInput(rating: _rating, comment: comment));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(24, 8, 24, 24 + keyboardHeight),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.l10n.writeReview,
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: 8),

            Text(
              context.l10n.howWouldYouRateThisBook,
              style: TextStyle(color: colors.onSurfaceVariant),
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final value = index + 1;

                return IconButton(
                  iconSize: 40,
                  onPressed: () {
                    setState(() => _rating = value);
                  },
                  icon: Icon(
                    value <= _rating
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: Colors.amber,
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            Text(
              context.l10n.yourComment,
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 8),

            TextField(
              controller: _commentController,
              maxLines: 5,
              maxLength: 1000,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: context.l10n.reviewCommentHint,
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            FilledButton.icon(
              onPressed: _rating == 0 || _commentController.text.trim().isEmpty
                  ? null
                  : _submit,
              icon: const Icon(Icons.send_rounded),
              label: Text(context.l10n.submitReview),
            ),
          ],
        ),
      ),
    );
  }
}
