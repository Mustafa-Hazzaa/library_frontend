class DashboardRange {
  const DashboardRange({required this.from, this.to});

  final DateTime from;


  final DateTime? to;

  bool get untilNow => to == null;

  factory DashboardRange.lastDays(int days) {
    final now = DateTime.now();
    return DashboardRange(
      from: DateTime(now.year, now.month, now.day - (days - 1)),
    );
  }

  factory DashboardRange.thisMonth() {
    final now = DateTime.now();
    return DashboardRange(from: DateTime(now.year, now.month, 1));
  }

  DashboardRange copyWith({
    DateTime? from,
    DateTime? to,
    bool clearTo = false,
  }) {
    return DashboardRange(
      from: from ?? this.from,
      to: clearTo ? null : (to ?? this.to),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is DashboardRange && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);
}