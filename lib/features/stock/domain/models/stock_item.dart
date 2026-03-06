class StockItem {
  const StockItem({
    required this.name,
    required this.quantity,
    required this.isSoldOut,
    this.tags = const [],
  });

  final String name;
  final int quantity;
  final bool isSoldOut;
  final List<String> tags;

  StockItem copyWith({
    String? name,
    int? quantity,
    bool? isSoldOut,
    List<String>? tags,
  }) {
    return StockItem(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      isSoldOut: isSoldOut ?? this.isSoldOut,
      tags: tags ?? this.tags,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockItem &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          quantity == other.quantity &&
          isSoldOut == other.isSoldOut &&
          _listEquals(tags, other.tags);

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(name, quantity, isSoldOut, Object.hashAll(tags));

  @override
  String toString() => 'StockItem(name: $name, quantity: $quantity, isSoldOut: $isSoldOut)';
}
