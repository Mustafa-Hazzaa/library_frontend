import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/book.dart';

import '../widgets/book_details_header.dart';
import '../widgets/book_details_overview.dart';
import '../widgets/book_details_reviews.dart';
import '../widgets/book_details_recommendations.dart';
import '../widgets/book_details_bottom_bar.dart';

class BookDetailsScreen extends ConsumerWidget {
  const BookDetailsScreen({
    super.key,
    required this.book,
    this.isAdmin = false,
  });
  final Book book;
  final bool isAdmin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppcColors.lightYellow,
      body: SingleChildScrollView(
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
      bottomNavigationBar: BookDetailsBottomBar(book: book, isAdmin: isAdmin),
    );
  }
}
