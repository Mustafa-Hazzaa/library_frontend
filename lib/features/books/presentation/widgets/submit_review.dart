import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_error.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/widgets/l10n.dart';
import '../../data/repositories/books_repository_provider.dart';
import '../providers/book_details_provider.dart';
import '../providers/book_reviews_provider.dart';
import '../widgets/write_review_sheet.dart';

Future<bool> submitReview(
  BuildContext context,
  WidgetRef ref, {
  required int bookId,
}) async {
  final input = await openWriteReviewSheet(context);

  if (input == null || !context.mounted) {
    return false;
  }

  try {
    final repository = ref.read(booksRepositoryProvider);

    await repository.createReview(
      bookId: bookId,
      rating: input.rating,
      comment: input.comment,
    );

    if (!context.mounted) return false;

    ref.invalidate(bookReviewsProvider(bookId));
    ref.invalidate(bookDetailsProvider(bookId));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.reviewSubmittedSuccessfully)),
    );

    return true;
  } on AppException catch (error) {
    if (!context.mounted) return false;

    final message = AppError.code(error.code).resolve(context.l10n);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  } catch (_) {
    if (!context.mounted) return false;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.l10n.authErrorGeneric)));
  }

  return false;
}
