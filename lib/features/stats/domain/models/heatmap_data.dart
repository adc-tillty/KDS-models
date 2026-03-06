
class HeatmapData {
  const HeatmapData({
    required this.hours,
    required this.slotLabels,
    required this.grid,
  });

  final List<int> hours;
  final List<String> slotLabels;
  final List<List<int>> grid;

  HeatmapData copyWith({
    List<int>? hours,
    List<String>? slotLabels,
    List<List<int>>? grid,
  }) {
    return HeatmapData(
      hours: hours ?? this.hours,
      slotLabels: slotLabels ?? this.slotLabels,
      grid: grid ?? this.grid,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HeatmapData &&
          runtimeType == other.runtimeType &&
          listEquals(hours, other.hours) &&
          listEquals(slotLabels, other.slotLabels) &&
          _gridEquals(grid, other.grid);

  static bool _gridEquals(List<List<int>> a, List<List<int>> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!listEquals(a[i], b[i])) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
        Object.hashAll(hours),
        Object.hashAll(slotLabels),
        Object.hashAll(grid.map(Object.hashAll)),
      );

  @override
  String toString() =>
      'HeatmapData(hours: ${hours.length}, slots: ${slotLabels.length})';
}
