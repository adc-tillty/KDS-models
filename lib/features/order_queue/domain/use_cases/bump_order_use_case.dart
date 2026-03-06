import '../repositories/order_repository.dart';

class BumpOrderUseCase {
  BumpOrderUseCase({required this.repository});

  final OrderRepository repository;

  Future<void> execute(String orderId) async {
    await repository.bumpOrder(orderId);
  }
}
