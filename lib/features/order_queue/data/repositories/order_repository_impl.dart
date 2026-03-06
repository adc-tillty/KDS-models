import '../../domain/models/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../services/order_service.dart';

class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl({required this.orderService});

  final OrderService orderService;

  @override
  Stream<List<Order>> watchActiveOrders() {
    return orderService.watchOrders(
      states: [OrderState.newOrder, OrderState.started],
    );
  }

  @override
  Stream<List<Order>> watchCompletedOrders() {
    return orderService.watchOrders(
      states: [OrderState.completed],
    );
  }

  @override
  Future<void> startOrder(String id) async {
    await orderService.updateOrderState(id, OrderState.started);
  }

  @override
  Future<void> unstartOrder(String id) async {
    await orderService.updateOrderState(id, OrderState.newOrder);
  }

  @override
  Future<void> bumpOrder(String id) async {
    await orderService.updateOrderState(id, OrderState.completed);
  }

  @override
  Future<void> recallOrder(String id) async {
    await orderService.updateOrderState(id, OrderState.recalled);
  }

  @override
  Future<void> updateStruckItems(
    String id,
    Map<String, bool> struckItems,
  ) async {
    await orderService.updateStruckItems(id, struckItems);
  }
}
