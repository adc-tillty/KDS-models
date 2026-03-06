import '../models/product_slot.dart';
import '../models/timeslot.dart';

class ProductOverviewData {
  const ProductOverviewData({
    required this.timeslots,
    required this.products,
  });

  final List<Timeslot> timeslots;
  final List<ProductSlot> products;
}

enum GroupByMode { none, category, course }

abstract interface class ProductOverviewRepository {
  Stream<ProductOverviewData> watchProductOverview({
    required int slotCount,
    required GroupByMode groupBy,
  });
}
