
class SourceMetric {
  const SourceMetric({
    required this.name,
    required this.count,
    required this.avgPrep,
    required this.onTimePercent,
    required this.avgItems,
    required this.avgWait,
  });

  final String name;
  final int count;
  final Duration avgPrep;
  final double onTimePercent;
  final double avgItems;
  final Duration avgWait;

  SourceMetric copyWith({
    String? name,
    int? count,
    Duration? avgPrep,
    double? onTimePercent,
    double? avgItems,
    Duration? avgWait,
  }) {
    return SourceMetric(
      name: name ?? this.name,
      count: count ?? this.count,
      avgPrep: avgPrep ?? this.avgPrep,
      onTimePercent: onTimePercent ?? this.onTimePercent,
      avgItems: avgItems ?? this.avgItems,
      avgWait: avgWait ?? this.avgWait,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SourceMetric &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          count == other.count &&
          avgPrep == other.avgPrep &&
          onTimePercent == other.onTimePercent &&
          avgItems == other.avgItems &&
          avgWait == other.avgWait;

  @override
  int get hashCode =>
      Object.hash(name, count, avgPrep, onTimePercent, avgItems, avgWait);

  @override
  String toString() => 'SourceMetric(name: $name, count: $count)';
}
