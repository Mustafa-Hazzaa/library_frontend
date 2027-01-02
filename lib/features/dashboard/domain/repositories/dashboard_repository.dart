import '../entities/borrowing_filter.dart';
import '../entities/borrowings_page.dart';
import '../entities/dashboard_range.dart';

abstract class DashboardRepository {
  Future<BorrowingsPage> getBorrowings({
    required DashboardRange range,
    int page = 1,
    int perPage = 100,
    BorrowingFilter filter = BorrowingFilter.all,
  });

  Future<void> returnBorrowing(int orderItemId);
}