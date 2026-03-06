
class OnTimeMetric {
  const OnTimeMetric({
    required this.early,
    required this.onTime,
    required this.late,
    required this.onTimeRate,
    required this.averageTime,
  });

  final int early;
  final int onTime;
  final int late;
  final double onTimeRate;
  final Duration averageTime;

  OnTimeMetric copyWith({
    int? early,
    int? onTime,
    int? late,
    double? onTimeRate,
    Duration? averageTime,
  }) {
    return OnTimeMetric(
      early: early ?? this.early,
      onTime: onTime ?? this.onTime,
      late: late ?? this.late,
      onTimeRate: onTimeRate ?? this.onTimeRate,
      averageTime: averageTime ?? this.averageTime,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnTimeMetric &&
          runtimeType == other.runtimeType &&
          early == other.early &&
          onTime == other.onTime &&
          late == other.late &&
          onTimeRate == other.onTimeRate &&
          averageTime == other.averageTime;

  @override
  int get hashCode =>
      Object.hash(early, onTime, late, onTimeRate, averageTime);

  @override
  String toString() =>
      'OnTimeMetric(early: $early, onTime: $onTime, late: $late, '
      'onTimeRate: $onTimeRate)';
}
