import '../../domain/models/order.dart';

class OrderService {
  Stream<List<Order>> watchOrders({required List<OrderState> states}) {
    // TODO: Implement Firestore snapshot listener
    // Query: orders where state in [states], ordered by createdAt ASC
    return const Stream.empty();
  }

  Future<void> updateOrderState(String id, OrderState newState) async {
    // TODO: Implement Firestore update
    // Sets state field + corresponding timestamp (startedAt/completedAt/recalledAt)
  }

  Future<void> updateStruckItems(
    String id,
    Map<String, bool> struckItems,
  ) async {
    // TODO: Implement Firestore update for struckItems map
  }
}
