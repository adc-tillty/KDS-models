import '../../domain/models/stock_category.dart';

class StockService {
  Stream<List<StockCategory>> watchStock() {
    // TODO: Implement Firestore stream for stock collection.
    return const Stream.empty();
  }

  Future<void> adjustQuantity(int catIndex, int itemIndex, int delta) async {
    // TODO: Implement Firestore quantity adjustment.
  }

  Future<void> setQuantity(int catIndex, int itemIndex, int qty) async {
    // TODO: Implement Firestore quantity set.
  }

  Future<void> toggleSoldOut(int catIndex, int itemIndex) async {
    // TODO: Implement Firestore soldOut toggle.
  }
}
