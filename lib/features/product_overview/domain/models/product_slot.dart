class ProductSlot {
  const ProductSlot({
    required this.productName,
    this.group,
    required this.slotQuantities,
    required this.total,
  });

  final String productName;
  final String? group;
  final List<int> slotQuantities;
  final int total;

  ProductSlot copyWith({
    String? productName,
    String? group,
    List<int>? slotQuantities,
    int? total,
  }) {
    return ProductSlot(
      productName: productName ?? this.productName,
      group: group ?? this.group,
      slotQuantities: slotQuantities ?? this.slotQuantities,
      total: total ?? this.total,
    );
  }
}
