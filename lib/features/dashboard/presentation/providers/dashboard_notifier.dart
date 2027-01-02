import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/dashboard_providers.dart';
import '../../domain/entities/borrow_record.dart';
import '../../domain/entities/borrowing_filter.dart';
import '../../domain/entities/dashboard_range.dart';

part 'dashboard_notifier.g.dart';

@riverpod
class DashboardRangeNotifier extends _$DashboardRangeNotifier {
  @override
  DashboardRange build() => DashboardRange.lastDays(30);

  void set(DashboardRange range) => state = range;
}

@riverpod
class BorrowingFilterNotifier extends _$BorrowingFilterNotifier {
  @override
  BorrowingFilter build() => BorrowingFilter.all;

  void set(BorrowingFilter filter) => state = filter;
}

Future<List<BorrowRecord>> _fetchAll(Ref ref, BorrowingFilter filter) async {
  final range = ref.watch(dashboardRangeProvider);
  final repository = ref.watch(dashboardRepositoryProvider);

  final records = <BorrowRecord>[];
  var page = 1;

  while (true) {
    final result = await repository.getBorrowings(
      range: range,
      page: page,
      filter: filter,
    );
    records.addAll(result.records);

    if (!result.hasMore || page >= 40) break;
    page++;
  }

  return records;
}

@riverpod
Future<List<BorrowRecord>> rangeBorrowings(Ref ref) {
  return _fetchAll(ref, BorrowingFilter.all);
}


@riverpod
Future<List<BorrowRecord>> listBorrowings(Ref ref) {
  final filter = ref.watch(borrowingFilterProvider);

 
  if (filter == BorrowingFilter.all) {
    return ref.watch(rangeBorrowingsProvider.future);
  }

  return _fetchAll(ref, filter);
}