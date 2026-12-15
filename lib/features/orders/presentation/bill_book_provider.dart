import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/bill.dart';
import '../data/sample_bills.dart';

// Run: dart run build_runner build   -> creates bill_book_provider.g.dart
part 'bill_book_provider.g.dart';

// The generator turns this function into `billsProvider`.
@riverpod
Future<List<Bill>> bills(Ref ref) async {
  return sampleBills; // TODO: call your API here
}
