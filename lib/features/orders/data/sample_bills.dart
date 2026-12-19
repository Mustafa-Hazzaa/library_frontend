import 'bill.dart';

// Fake data so you can see the UI before the API is ready.
// Later: replace with a repository that calls your backend with Dio.
final sampleBills = <Bill>[
  Bill(
    id: '#BB-000412',
    username: 'Sample User',
    phone: '+963 900 000 000',
    address: '12 Example St, Damascus',
    orderDate: DateTime(2026, 12, 1),
    pricePerDay: 0.5,
    status: BillStatus.active,
    items: [
      BillItem(title: 'Clean Code', dueDate: DateTime(2026, 12, 15), days: 14, price: 7.0, status: ItemStatus.returned),
      BillItem(title: 'The Pragmatic Programmer', dueDate: DateTime(2026, 12, 8), days: 7, price: 3.5, status: ItemStatus.overdue),
      BillItem(title: 'Design Patterns', dueDate: DateTime(2026, 12, 22), days: 21, price: 10.5, status: ItemStatus.borrowed),
    ],
  ),
  Bill(
    id: '#BB-000413',
    username: 'Sample User',
    phone: '+963 900 000 000',
    address: '12 Example St, Damascus',
    orderDate: DateTime(2026, 12, 1),
    pricePerDay: 0.5,
    status: BillStatus.completed,
    items: [
      for (var i = 1; i <= 7; i++)
        BillItem(
          title: 'Book number $i',
          dueDate: DateTime(2026, 12, 1 + i * 3),
          days: i * 3,
          price: i * 1.5,
          status: ItemStatus.returned,
        ),
    ],
  ),
];
