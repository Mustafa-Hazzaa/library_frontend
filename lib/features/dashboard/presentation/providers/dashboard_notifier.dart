import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/dashboard_providers.dart';
import '../../domain/entities/borrow_record.dart';
import '../../domain/entities/dashboard_range.dart';

part 'dashboard_notifier.g.dart';

@riverpod
class DashboardRangeNotifier extends _$DashboardRangeNotifier {
  @override
  DashboardRange build() => DashboardRange.lastDays(30);

  void set(DashboardRange range) => state = range;
}

@riverpod
Future<List<BorrowRecord>> rangeBorrowings(Ref ref) async {
  final range = ref.watch(dashboardRangeProvider);
  final repository = ref.watch(dashboardRepositoryProvider);

  final records = <BorrowRecord>[];
  var page = 1;

  while (true) {
    final result = await repository.getBorrowings(
      range: range,
      page: page,
      perPage: 100,
    );
    records.addAll(result.records);

       if (!result.hasMore || page >= 40) break;
    page++;
  }

  return records;
}