import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/order.dart';
import '../domain/repositories/order_repository.dart';
import '../domain/use_cases/bump_order_use_case.dart';
import '../domain/use_cases/recall_order_use_case.dart';

class OrderQueueState {
  const OrderQueueState({
    this.orders = const [],
    this.completedOrders = const [],
    this.currentPage = 0,
    this.gridCols = 4,
    this.gridRows = 3,
    this.showRecallPanel = false,
    this.showSettings = false,
  });

  final List<Order> orders;
  final List<Order> completedOrders;
  final int currentPage;
  final int gridCols;
  final int gridRows;
  final bool showRecallPanel;
  final bool showSettings;

  int get pageSize => gridCols * gridRows;
  int get totalPages => (orders.length / pageSize).ceil().clamp(1, 999);

  List<Order> get pagedOrders {
    final start = currentPage * pageSize;
    if (start >= orders.length) return [];
    final end = (start + pageSize).clamp(0, orders.length);
    return orders.sublist(start, end);
  }

  OrderQueueState copyWith({
    List<Order>? orders,
    List<Order>? completedOrders,
    int? currentPage,
    int? gridCols,
    int? gridRows,
    bool? showRecallPanel,
    bool? showSettings,
  }) {
    return OrderQueueState(
      orders: orders ?? this.orders,
      completedOrders: completedOrders ?? this.completedOrders,
      currentPage: currentPage ?? this.currentPage,
      gridCols: gridCols ?? this.gridCols,
      gridRows: gridRows ?? this.gridRows,
      showRecallPanel: showRecallPanel ?? this.showRecallPanel,
      showSettings: showSettings ?? this.showSettings,
    );
  }
}

class OrderQueueViewModel extends Notifier<OrderQueueState> {
  OrderQueueViewModel({
    required this.repository,
    required this.bumpOrderUseCase,
    required this.recallOrderUseCase,
  });

  final OrderRepository repository;
  final BumpOrderUseCase bumpOrderUseCase;
  final RecallOrderUseCase recallOrderUseCase;

  @override
  OrderQueueState build() {
    _watchOrders();
    return const OrderQueueState();
  }

  void _watchOrders() {
    repository.watchActiveOrders().listen((orders) {
      state = state.copyWith(orders: orders, currentPage: 0);
    });
    repository.watchCompletedOrders().listen((completed) {
      state = state.copyWith(completedOrders: completed);
    });
  }

  Future<void> startOrder(String id) async {
    await repository.startOrder(id);
  }

  Future<void> bumpOrder(String id) async {
    await bumpOrderUseCase.execute(id);
  }

  Future<void> recallOrder(String id) async {
    await recallOrderUseCase.execute(id);
  }

  void toggleStrike(String orderId, String key) {
    final order = state.orders.firstWhere((o) => o.id == orderId);
    final newStruckItems = Map<String, bool>.from(order.struckItems);
    if (newStruckItems.containsKey(key)) {
      newStruckItems.remove(key);
    } else {
      newStruckItems[key] = true;
    }
    repository.updateStruckItems(orderId, newStruckItems);
  }

  void nextPage() {
    if (state.currentPage < state.totalPages - 1) {
      state = state.copyWith(currentPage: state.currentPage + 1);
    }
  }

  void prevPage() {
    if (state.currentPage > 0) {
      state = state.copyWith(currentPage: state.currentPage - 1);
    }
  }

  void setCols(int n) {
    state = state.copyWith(gridCols: n.clamp(1, 8), currentPage: 0);
  }

  void setRows(int n) {
    state = state.copyWith(gridRows: n.clamp(1, 6), currentPage: 0);
  }

  void toggleRecallPanel() {
    state = state.copyWith(showRecallPanel: !state.showRecallPanel);
  }

  void toggleSettings() {
    state = state.copyWith(showSettings: !state.showSettings);
  }
}
