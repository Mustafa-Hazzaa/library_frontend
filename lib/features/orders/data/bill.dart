// The 7 bill statuses. Each one has its own stamp SVG: assets/stamps/stamp_<name>.svg
enum BillStatus { pending, cancelled, approved, rejected, failed, completed, active }

// Status of ONE book inside a bill.
enum ItemStatus { borrowed, returned, overdue }

class BillItem {
  const BillItem({
    required this.title,
    required this.dueDate,
    required this.days,
    required this.price,
    required this.status,
  });

  final String title;
  final DateTime dueDate;
  final int days; // how long this book is borrowed
  final double price; // days x price per day (the backend should send this)
  final ItemStatus status;
}

class Bill {
  const Bill({
    required this.id,
    required this.username,
    required this.phone,
    required this.address,
    required this.orderDate,
    required this.pricePerDay,
    required this.items,
    required this.status,
  });

  final String id, username, phone, address;
  final DateTime orderDate;
  final double pricePerDay;
  final List<BillItem> items;
  final BillStatus status;

  // fold = go through the list and keep a running sum.
  double get total => items.fold(0.0, (sum, item) => sum + item.price);
}

// How many books fit on one page of the pad.
const kItemsPerPage = 5;

// One physical page of the pad. A bill with 7 books becomes 2 sheets.
class BillSheet {
  const BillSheet({
    required this.bill,
    required this.pageNumber,
    required this.pageCount,
    required this.items,
    required this.broughtForward,
  });

  final Bill bill;
  final int pageNumber; // starts at 1
  final int pageCount;
  final List<BillItem> items; // only the books on THIS page
  final double broughtForward; // sum of the pages before this one

  bool get isFirst => pageNumber == 1;
  bool get isLast => pageNumber == pageCount;
  int get itemsBefore => (pageNumber - 1) * kItemsPerPage;
  double get subtotal =>
      broughtForward + items.fold(0.0, (sum, item) => sum + item.price);
}

// Cuts a bill into sheets of kItemsPerPage books.
List<BillSheet> paginate(Bill bill) {
  final pageCount =
      bill.items.isEmpty ? 1 : (bill.items.length / kItemsPerPage).ceil();
  var carried = 0.0;
  return List.generate(pageCount, (i) {
    final slice =
        bill.items.skip(i * kItemsPerPage).take(kItemsPerPage).toList();
    final sheet = BillSheet(
      bill: bill,
      pageNumber: i + 1,
      pageCount: pageCount,
      items: slice,
      broughtForward: carried,
    );
    carried = sheet.subtotal;
    return sheet;
  });
}
