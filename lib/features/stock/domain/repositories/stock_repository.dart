import '../models/stock_category.dart';

abstract interface class StockRepository {
  Stream<List<StockCategory>> watchStock();

  Future<void> adjustQuantity(int catIndex, int itemIndex, int delta);

  Future<void> setQuantity(int catIndex, int itemIndex, int qty);

  Future<void> toggleSoldOut(int catIndex, int itemIndex);
}
