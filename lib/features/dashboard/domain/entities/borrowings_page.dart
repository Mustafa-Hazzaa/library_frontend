import 'borrow_record.dart';

class BorrowingsPage {
  const BorrowingsPage({
    required this.records,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  final List<BorrowRecord> records;
  final int currentPage;
  final int lastPage;
  final int total;

  bool get hasMore => currentPage < lastPage;
}