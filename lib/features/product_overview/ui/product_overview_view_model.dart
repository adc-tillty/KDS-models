import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/product_slot.dart';
import '../domain/models/timeslot.dart';
import '../domain/repositories/product_overview_repository.dart';

class ProductOverviewState {
  const ProductOverviewState({
    this.timeslots = const [],
    this.products = const [],
    this.timeslotCount = 4,
    this.groupBy = GroupByMode.none,
    this.showSettings = false,
  });

  final List<Timeslot> timeslots;
  final List<ProductSlot> products;
  final int timeslotCount;
  final GroupByMode groupBy;
  final bool showSettings;

  Map<String, List<ProductSlot>> get groupedProducts {
    if (groupBy == GroupByMode.none) {
      return {'': products};
    }
    final groups = <String, List<ProductSlot>>{};
    for (final p in products) {
      final key = p.group ?? 'Ungrouped';
      groups.putIfAbsent(key, () => []).add(p);
    }
    return groups;
  }

  ProductOverviewState copyWith({
    List<Timeslot>? timeslots,
    List<ProductSlot>? products,
    int? timeslotCount,
    GroupByMode? groupBy,
    bool? showSettings,
  }) {
    return ProductOverviewState(
      timeslots: timeslots ?? this.timeslots,
      products: products ?? this.products,
      timeslotCount: timeslotCount ?? this.timeslotCount,
      groupBy: groupBy ?? this.groupBy,
      showSettings: showSettings ?? this.showSettings,
    );
  }
}

class ProductOverviewViewModel extends Notifier<ProductOverviewState> {
  ProductOverviewViewModel({required this.repository});

  final ProductOverviewRepository repository;

  @override
  ProductOverviewState build() {
    _watchData();
    return const ProductOverviewState();
  }

  void _watchData() {
    repository
        .watchProductOverview(
          slotCount: state.timeslotCount,
          groupBy: state.groupBy,
        )
        .listen((data) {
      state = state.copyWith(
        timeslots: data.timeslots,
        products: data.products,
      );
    });
  }

  void setTimeslotCount(int n) {
    state = state.copyWith(timeslotCount: n.clamp(1, 12));
    _watchData();
  }

  void setGroupBy(GroupByMode mode) {
    state = state.copyWith(groupBy: mode);
    _watchData();
  }

  void toggleSettings() {
    state = state.copyWith(showSettings: !state.showSettings);
  }
}
