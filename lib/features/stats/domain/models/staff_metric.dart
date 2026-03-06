
class StaffMetric {
  const StaffMetric({
    required this.name,
    required this.orders,
    required this.avgPrep,
    required this.avgReaction,
    required this.onTimePercent,
  });

  final String name;
  final int orders;
  final Duration avgPrep;
  final Duration avgReaction;
  final double onTimePercent;

  StaffMetric copyWith({
    String? name,
    int? orders,
    Duration? avgPrep,
    Duration? avgReaction,
    double? onTimePercent,
  }) {
    return StaffMetric(
      name: name ?? this.name,
      orders: orders ?? this.orders,
      avgPrep: avgPrep ?? this.avgPrep,
      avgReaction: avgReaction ?? this.avgReaction,
      onTimePercent: onTimePercent ?? this.onTimePercent,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StaffMetric &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          orders == other.orders &&
          avgPrep == other.avgPrep &&
          avgReaction == other.avgReaction &&
          onTimePercent == other.onTimePercent;

  @override
  int get hashCode =>
      Object.hash(name, orders, avgPrep, avgReaction, onTimePercent);

  @override
  String toString() => 'StaffMetric(name: $name, orders: $orders)';
}
