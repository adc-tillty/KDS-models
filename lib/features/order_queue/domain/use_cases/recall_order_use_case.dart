import '../repositories/order_repository.dart';

class RecallOrderUseCase {
  RecallOrderUseCase({required this.repository});

  final OrderRepository repository;

  Future<void> execute(String orderId) async {
    await repository.recallOrder(orderId);
  }
}
