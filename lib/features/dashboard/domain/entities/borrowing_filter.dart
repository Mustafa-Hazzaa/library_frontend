enum BorrowingFilter {
  all,
  overdue,
  closestDue;

  String? get apiValue => switch (this) {
    BorrowingFilter.all => null,
    BorrowingFilter.overdue => 'overdue',
    BorrowingFilter.closestDue => 'closest_due',
  };
}