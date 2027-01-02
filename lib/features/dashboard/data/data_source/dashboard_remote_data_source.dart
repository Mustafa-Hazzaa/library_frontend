import 'package:dio/dio.dart';
import 'package:library_frontend/features/dashboard/domain/entities/borrowing_filter.dart';

import '../../domain/entities/dashboard_range.dart';
import '../models/borrow_record_model.dart';

class DashboardRemoteDataSource {
  const DashboardRemoteDataSource({required this._dio});

  final Dio _dio;

  String _day(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  Future<BorrowingsPageModel> getBorrowings({
    required DashboardRange range,
    int page = 1,
    int perPage = 100,
    BorrowingFilter filter = BorrowingFilter.all,
  }) async {
    final result = await _dio.get(
      '/admin/borrowings',
      queryParameters: {
        'page': page,
        'from': _day(range.from),
        if (range.to != null) 'to': _day(range.to!),
        if (filter.apiValue != null) 'filter': filter.apiValue,
      },
    );

    return BorrowingsPageModel.fromJson(
      Map<String, dynamic>.from(result.data as Map),
    );
  }

    Future<void> returnBorrowing(int orderItemId) async {
    await _dio.patch('/admin/borrowings/$orderItemId/return');
  }
}