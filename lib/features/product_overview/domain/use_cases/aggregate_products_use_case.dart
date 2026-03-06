import '../../../order_queue/domain/models/order.dart';
import '../models/product_slot.dart';
import '../models/timeslot.dart';
import '../repositories/product_overview_repository.dart';

class AggregateProductsUseCase {
  ProductOverviewData execute({
    required List<Order> activeOrders,
    required int slotCount,
    required int slotMinutes,
    required GroupByMode groupBy,
  }) {
    final now = DateTime.now();

    // Build timeslot labels
    final timeslots = List.generate(slotCount, (i) {
      final start = now.add(Duration(minutes: i * slotMinutes));
      final label =
          '${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}';
      return Timeslot(label: label, isCurrent: i == 0);
    });

    // Tally items into slots
    final itemTallies = <String, List<int>>{};
    final itemGroups = <String, String>{};

    for (final order in activeOrders) {
      final slotIndex = _slotForOrder(order, now, slotMinutes, slotCount);
      if (slotIndex < 0 || slotIndex >= slotCount) continue;

      for (final item in order.allItems) {
        itemTallies.putIfAbsent(
          item.name,
          () => List.filled(slotCount, 0),
        );
        itemTallies[item.name]![slotIndex] += item.quantity;
      }
    }

    // Build product slots
    final products = itemTallies.entries.map((e) {
      final total = e.value.fold<int>(0, (sum, v) => sum + v);
      return ProductSlot(
        productName: e.key,
        group: itemGroups[e.key],
        slotQuantities: e.value,
        total: total,
      );
    }).toList()
      ..sort((a, b) => a.productName.compareTo(b.productName));

    return ProductOverviewData(
      timeslots: timeslots,
      products: products,
    );
  }

  int _slotForOrder(
    Order order,
    DateTime now,
    int slotMinutes,
    int slotCount,
  ) {
    if (order.readyBy != null) {
      final diff = order.readyBy!.difference(now).inMinutes;
      return (diff / slotMinutes).floor().clamp(0, slotCount - 1);
    }
    // Default: current slot
    return 0;
  }
}
