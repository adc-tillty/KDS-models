import '../../../order_queue/domain/models/order.dart';
import '../../../order_queue/domain/repositories/order_repository.dart';
import '../../domain/models/product_slot.dart';
import '../../domain/models/timeslot.dart';
import '../../domain/repositories/product_overview_repository.dart';
import '../../domain/use_cases/aggregate_products_use_case.dart';

class ProductOverviewRepositoryImpl implements ProductOverviewRepository {
  ProductOverviewRepositoryImpl({
    required this.orderRepository,
    required this.aggregateProductsUseCase,
    this.slotMinutes = 10,
  });

  final OrderRepository orderRepository;
  final AggregateProductsUseCase aggregateProductsUseCase;
  final int slotMinutes;

  @override
  Stream<ProductOverviewData> watchProductOverview({
    required int slotCount,
    required GroupByMode groupBy,
  }) {
    return orderRepository.watchActiveOrders().map((orders) {
      return aggregateProductsUseCase.execute(
        activeOrders: orders,
        slotCount: slotCount,
        slotMinutes: slotMinutes,
        groupBy: groupBy,
      );
    });
  }
}
