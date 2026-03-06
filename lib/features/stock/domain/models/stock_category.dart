import 'stock_item.dart';

class StockCategory {
  const StockCategory({
    required this.name,
    this.items = const [],
  });

  final String name;
  final List<StockItem> items;

  StockCategory copyWith({
    String? name,
    List<StockItem>? items,
  }) {
    return StockCategory(
      name: name ?? this.name,
      items: items ?? this.items,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockCategory &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          _listEquals(items, other.items);

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(name, Object.hashAll(items));

  @override
  String toString() => 'StockCategory(name: $name, items: ${items.length})';
}
