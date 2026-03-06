import 'modifier.dart';

class OrderItem {
  const OrderItem({
    required this.name,
    required this.quantity,
    this.note,
    this.modifiers,
  });

  final String name;
  final int quantity;
  final String? note;
  final List<Modifier>? modifiers;

  OrderItem copyWith({
    String? name,
    int? quantity,
    String? note,
    List<Modifier>? modifiers,
  }) {
    return OrderItem(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      note: note ?? this.note,
      modifiers: modifiers ?? this.modifiers,
    );
  }
}
