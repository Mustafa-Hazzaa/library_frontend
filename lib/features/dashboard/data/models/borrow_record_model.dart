import '../../domain/entities/borrow_record.dart';

double _number(dynamic value) => double.tryParse('${value ?? 0}') ?? 0;

DateTime? _date(dynamic value) {
  if (value == null) return null;
  return DateTime.tryParse('$value')?.toLocal();
}

class BorrowRecordModel {
  const BorrowRecordModel({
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

  factory BorrowRecordModel.fromJson(Map<String, dynamic> json) {
    final book = json['book'];
    final user = json['user'];

    return BorrowRecordModel(
      id: int.tryParse('${json['id']}') ?? 0,
      bookTitle: book is Map ? '${book['title'] ?? ''}' : '',
      userName: user is Map ? '${user['name'] ?? ''}' : null,
      days: int.tryParse('${json['borrowing_days'] ?? 0}') ?? 0,
      dailyRate: _number(json['daily_rate']),
      subtotal: _number(json['subtotal']),
      status: '${json['status'] ?? ''}',
      borrowedAt: _date(json['borrowed_at']),
      dueAt: _date(json['due_at']),
    );
  }

  BorrowRecord toEntity() {
    return BorrowRecord(
      id: id,
      bookTitle: bookTitle,
      userName: userName,
      days: days,
      dailyRate: dailyRate,
      subtotal: subtotal,
      status: status,
      borrowedAt: borrowedAt,
      dueAt: dueAt,
    );
  }
}

class BorrowingsPageModel {
  const BorrowingsPageModel({
    required this.records,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  final List<BorrowRecordModel> records;
  final int currentPage;
  final int lastPage;
  final int total;

  factory BorrowingsPageModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final meta = json['meta'];

    final records = data is List
        ? data
              .whereType<Map>()
              .map((e) => BorrowRecordModel.fromJson(Map<String, dynamic>.from(e)))
              .toList()
        : <BorrowRecordModel>[];

    int metaInt(String key, int fallback) =>
        meta is Map ? int.tryParse('${meta[key]}') ?? fallback : fallback;

    return BorrowingsPageModel(
      records: records,
      currentPage: metaInt('current_page', 1),
      lastPage: metaInt('last_page', 1),
      total: metaInt('total', records.length),
    );
  }
}