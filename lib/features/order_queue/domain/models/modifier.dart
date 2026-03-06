enum ModifierType {
  add('add'),
  remove('remove'),
  info('info');

  const ModifierType(this.value);
  final String value;

  static ModifierType fromString(String value) =>
      ModifierType.values.firstWhere((e) => e.value == value);
}

class Modifier {
  const Modifier({
    required this.type,
    required this.text,
    this.quantity = 1,
  });

  final ModifierType type;
  final String text;
  final int quantity;

  Modifier copyWith({
    ModifierType? type,
    String? text,
    int? quantity,
  }) {
    return Modifier(
      type: type ?? this.type,
      text: text ?? this.text,
      quantity: quantity ?? this.quantity,
    );
  }
}
