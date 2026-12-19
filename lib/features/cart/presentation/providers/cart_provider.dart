import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
 
// Run: dart run build_runner build --delete-conflicting-outputs
// -> creates cart_provider.g.dart (and the `cartProvider` variable)
part 'cart_provider.g.dart';
 
// keepAlive: the cart must not be thrown away when no screen is watching it.
@Riverpod(keepAlive: true)
class Cart extends _$Cart {
  @override
  List<Book> build() => []; // the cart starts empty
 
  // Never change `state` in place (state.add(...)).
  // Always give it a NEW list, that is how Riverpod knows something changed.
 
  bool contains(Book book) => state.any((b) => b.id == book.id);
 
  void add(Book book) {
    if (contains(book)) return;
    state = [...state, book];
  }
 
  void remove(Book book) {
    state = state.where((b) => b.id != book.id).toList();
  }
 
  // Used by "Undo": put the book back where it was.
  void insertAt(int index, Book book) {
    if (contains(book)) return;
    final list = [...state];
    list.insert(list.length < index ? list.length : index, book);
    state = list;
  }
 
  // Used after an order: remove all the ordered books at once.
  void removeMany(Set<int> ids) {
    state = state.where((b) => !ids.contains(b.id)).toList();
  }
}