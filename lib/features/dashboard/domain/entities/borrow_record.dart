class BorrowRecord {
  const BorrowRecord({
    required this.id,
    required this.bookTitle,
    required this.days,
    required this.dailyRate,
    required this.subtotal,
    required this.status,
    this.userName,
    this.borrowedAt,
    this.dueAt,
  });

  final int id;
  final String bookTitle;
  final String? userName;
  final int days;
  final double dailyRate;
  final double subtotal;
  final String status;
  final DateTime? borrowedAt;
  final DateTime? dueAt;
}