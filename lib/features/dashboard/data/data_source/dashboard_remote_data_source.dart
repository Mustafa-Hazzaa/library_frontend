import 'package:dio/dio.dart';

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
  }) async {
    final result = await _dio.get(
      '/admin/borrowings',
      queryParameters: {
        'page': page,
        'per_page': perPage,
        'from': _day(range.from), 
        if (range.to != null) 'to': _day(range.to!),
      },
    );

    return BorrowingsPageModel.fromJson(
      Map<String, dynamic>.from(result.data as Map),
    );
  }
}