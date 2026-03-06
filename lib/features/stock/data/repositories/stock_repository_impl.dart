import '../../domain/models/stock_category.dart';
import '../../domain/repositories/stock_repository.dart';
import '../services/stock_service.dart';

class StockRepositoryImpl implements StockRepository {
  const StockRepositoryImpl(this._service);

  final StockService _service;

  @override
  Stream<List<StockCategory>> watchStock() => _service.watchStock();

  @override
  Future<void> adjustQuantity(int catIndex, int itemIndex, int delta) =>
      _service.adjustQuantity(catIndex, itemIndex, delta);

  @override
  Future<void> setQuantity(int catIndex, int itemIndex, int qty) =>
      _service.setQuantity(catIndex, itemIndex, qty);

  @override
  Future<void> toggleSoldOut(int catIndex, int itemIndex) =>
      _service.toggleSoldOut(catIndex, itemIndex);
}
