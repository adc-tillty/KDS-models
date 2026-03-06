
class SpeedMetric {
  const SpeedMetric({
    required this.orderType,
    required this.reactionTime,
    required this.prepTime,
    required this.totalTime,
    required this.orderCount,
  });

  final String orderType;
  final Duration reactionTime;
  final Duration prepTime;
  final Duration totalTime;
  final int orderCount;

  SpeedMetric copyWith({
    String? orderType,
    Duration? reactionTime,
    Duration? prepTime,
    Duration? totalTime,
    int? orderCount,
  }) {
    return SpeedMetric(
      orderType: orderType ?? this.orderType,
      reactionTime: reactionTime ?? this.reactionTime,
      prepTime: prepTime ?? this.prepTime,
      totalTime: totalTime ?? this.totalTime,
      orderCount: orderCount ?? this.orderCount,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpeedMetric &&
          runtimeType == other.runtimeType &&
          orderType == other.orderType &&
          reactionTime == other.reactionTime &&
          prepTime == other.prepTime &&
          totalTime == other.totalTime &&
          orderCount == other.orderCount;

  @override
  int get hashCode =>
      Object.hash(orderType, reactionTime, prepTime, totalTime, orderCount);

  @override
  String toString() =>
      'SpeedMetric(orderType: $orderType, orderCount: $orderCount)';
}
