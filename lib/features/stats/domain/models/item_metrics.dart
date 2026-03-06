class ItemMetrics {
  const ItemMetrics({
    required this.totalItems,
    required this.completedItems,
    required this.inProgressItems,
    required this.pendingItems,
    required this.avgItemsPerOrder,
    required this.topItems,
    required this.byCategory,
  });

  final int totalItems;
  final int completedItems;
  final int inProgressItems;
  final int pendingItems;
  final double avgItemsPerOrder;
  final List<MapEntry<String, int>> topItems;
  final Map<String, int> byCategory;

  ItemMetrics copyWith({
    int? totalItems,
    int? completedItems,
    int? inProgressItems,
    int? pendingItems,
    double? avgItemsPerOrder,
    List<MapEntry<String, int>>? topItems,
    Map<String, int>? byCategory,
  }) {
    return ItemMetrics(
      totalItems: totalItems ?? this.totalItems,
      completedItems: completedItems ?? this.completedItems,
      inProgressItems: inProgressItems ?? this.inProgressItems,
      pendingItems: pendingItems ?? this.pendingItems,
      avgItemsPerOrder: avgItemsPerOrder ?? this.avgItemsPerOrder,
      topItems: topItems ?? this.topItems,
      byCategory: byCategory ?? this.byCategory,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItemMetrics &&
          runtimeType == other.runtimeType &&
          totalItems == other.totalItems &&
          completedItems == other.completedItems &&
          inProgressItems == other.inProgressItems &&
          pendingItems == other.pendingItems &&
          avgItemsPerOrder == other.avgItemsPerOrder &&
          _listEquals(topItems, other.topItems) &&
          _mapEquals(byCategory, other.byCategory);

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  static bool _mapEquals<K, V>(Map<K, V> a, Map<K, V> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (final key in a.keys) {
      if (!b.containsKey(key) || a[key] != b[key]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
        totalItems,
        completedItems,
        inProgressItems,
        pendingItems,
        avgItemsPerOrder,
        Object.hashAll(topItems),
        Object.hashAll(byCategory.entries),
      );

  @override
  String toString() =>
      'ItemMetrics(totalItems: $totalItems, completedItems: $completedItems)';
}
