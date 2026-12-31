import 'package:library_frontend/features/books/data/repositories/books_repository_provider.dart';
import 'package:library_frontend/features/home/domain/entities/home_books.dart';
import 'package:library_frontend/features/home/domain/entities/return_reminder.dart';
import 'package:library_frontend/features/orders/presentation/providers/orders_provider.dart';
import 'package:library_frontend/features/profile/presentation/widgets/language_selector.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
 
// Run: dart run build_runner build --delete-conflicting-outputs
part 'home_provider.g.dart';
 
// First page of books, split into "recent" and "top rated".
// It is separate from booksProvider on purpose: the Books tab has its own
// search and filters, and Home must not change when the user filters there.
@riverpod
Future<HomeBooks> homeBooks(Ref ref) async {
  ref.watch(localeProvider); // titles are translated: reload on language change
  final page = await ref.watch(booksRepositoryProvider).getBooks();
  return HomeBooks.fromBooks(page.books);
}
 
// Real data: comes from the orders the backend sends.
@riverpod
Future<ReturnReminder?> returnReminder(Ref ref) async {
  final orders = await ref.watch(orderControllerProvider.future);
  return ReturnReminder.fromOrders(orders);
}
 