import '../../domain/entities/borrowings_page.dart';
import '../../domain/entities/dashboard_range.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../data_source/dashboard_remote_data_source.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl({
    required DashboardRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final DashboardRemoteDataSource _remoteDataSource;

  @override
  Future<BorrowingsPage> getBorrowings({
    required DashboardRange range,
    int page = 1,
    int perPage = 100,
  }) async {
    final result = await _remoteDataSource.getBorrowings(
      range: range,
      page: page,
      perPage: perPage,
    );

    return BorrowingsPage(
      records: result.records.map((r) => r.toEntity()).toList(),
      currentPage: result.currentPage,
      lastPage: result.lastPage,
      total: result.total,
    );
  }
}