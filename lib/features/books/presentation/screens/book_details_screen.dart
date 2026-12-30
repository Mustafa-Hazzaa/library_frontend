import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/book.dart';

import '../providers/book_details_provider.dart';
import '../providers/book_reviews_provider.dart';

import '../widgets/book_details_header.dart';
import '../widgets/book_details_overview.dart';
import '../widgets/book_details_reviews.dart';
import '../widgets/book_details_recommendations.dart';
import '../widgets/book_details_bottom_bar.dart';

class BookDetailsScreen extends ConsumerWidget {
  const BookDetailsScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdmin = ref.watch(authProvider).isAdmin;

    return Scaffold(
      backgroundColor: AppcColors.lightYellow,
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([
            ref.refresh(bookDetailsProvider(book.id).future),
            ref.refresh(bookReviewsProvider(book.id).future),
          ]);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookDetailsHeader(book: book),
              const SizedBox(height: 74),
              BookDetailsOverview(book: book),
              BookDetailsReviews(book: book),
              BookDetailsRecommendations(book: book),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BookDetailsBottomBar(
        book: book,
        isAdmin: isAdmin,
      ),
    );
  }
}