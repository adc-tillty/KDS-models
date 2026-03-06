import '../models/order.dart';

abstract interface class OrderRepository {
  Stream<List<Order>> watchActiveOrders();
  Stream<List<Order>> watchCompletedOrders();
  Future<void> startOrder(String id);
  Future<void> unstartOrder(String id);
  Future<void> bumpOrder(String id);
  Future<void> recallOrder(String id);
  Future<void> updateStruckItems(String id, Map<String, bool> struckItems);
}
