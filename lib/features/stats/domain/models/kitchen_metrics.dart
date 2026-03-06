
class KitchenMetrics {
  const KitchenMetrics({
    required this.pending,
    required this.inProgress,
    required this.completed,
    required this.total,
    required this.throughput,
  });

  final int pending;
  final int inProgress;
  final int completed;
  final int total;
  final double throughput;

  KitchenMetrics copyWith({
    int? pending,
    int? inProgress,
    int? completed,
    int? total,
    double? throughput,
  }) {
    return KitchenMetrics(
      pending: pending ?? this.pending,
      inProgress: inProgress ?? this.inProgress,
      completed: completed ?? this.completed,
      total: total ?? this.total,
      throughput: throughput ?? this.throughput,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KitchenMetrics &&
          runtimeType == other.runtimeType &&
          pending == other.pending &&
          inProgress == other.inProgress &&
          completed == other.completed &&
          total == other.total &&
          throughput == other.throughput;

  @override
  int get hashCode =>
      Object.hash(pending, inProgress, completed, total, throughput);

  @override
  String toString() =>
      'KitchenMetrics(pending: $pending, inProgress: $inProgress, '
      'completed: $completed, total: $total, throughput: $throughput)';
}
