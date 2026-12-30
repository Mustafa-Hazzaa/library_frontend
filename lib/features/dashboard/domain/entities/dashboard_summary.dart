import 'borrow_record.dart';

class DashboardSummary {
  const DashboardSummary({required this.borrowCount, required this.profit});

  final int borrowCount;
  final double profit;

  static const _excluded = {'cancelled', 'rejected', 'failed'};

  factory DashboardSummary.fromRecords(List<BorrowRecord> records) {
    var profit = 0.0;
    for (final record in records) {
      if (_excluded.contains(record.status)) continue;
      profit += record.subtotal;
    }
    return DashboardSummary(borrowCount: records.length, profit: profit);
  }
}