class CreateOrderItem {
  final int bookId;
  final int borrowingDays;

  const CreateOrderItem({
    required this.bookId,
    required this.borrowingDays,
  });
}