import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/home/presentation/providers/home_provider.dart';
import 'package:library_frontend/features/home/presentation/widgets/genre_chips.dart';
import 'package:library_frontend/features/home/presentation/widgets/home_header.dart';
import 'package:library_frontend/features/home/presentation/widgets/recent_books_row.dart';
import 'package:library_frontend/features/home/presentation/widgets/return_soon_card.dart';
import 'package:library_frontend/features/home/presentation/widgets/top_rated_list.dart';
import 'package:library_frontend/features/orders/presentation/providers/orders_provider.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});
 
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeBooks = ref.watch(homeBooksProvider);
 
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(orderControllerProvider);
          ref.invalidate(homeBooksProvider);
          await ref.read(homeBooksProvider.future);
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            MediaQuery.paddingOf(context).bottom + 100,
          ),
          children: [
            const HomeHeader(),
            const SizedBox(height: 20),
            const ReturnSoonCard(),
            const GenreChips(),
            homeBooks.when(
              loading: () => const Padding(
                padding: EdgeInsets.only(top: 48),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (_, _) => Column(
                children: [
                  Text(context.l10n.loadingError),
                  TextButton(
                    onPressed: () => ref.invalidate(homeBooksProvider),
                    child: Text(context.l10n.retry),
                  ),
                ],
              ),
              data: (data) => Column(
                children: [
                  RecentBooksRow(books: data.recent),
                  TopRatedList(books: data.topRated),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 