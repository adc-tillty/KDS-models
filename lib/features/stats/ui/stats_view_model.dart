import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/heatmap_data.dart';
import '../domain/models/item_metrics.dart';
import '../domain/models/kitchen_metrics.dart';
import '../domain/models/on_time_metric.dart';
import '../domain/models/source_metric.dart';
import '../domain/models/speed_metric.dart';
import '../domain/models/staff_metric.dart';
import '../domain/repositories/stats_repository.dart';

class StatsState {
  const StatsState({
    this.kitchenMetrics,
    this.speedMetrics,
    this.onTimeMetric,
    this.sourceMetrics,
    this.staffMetrics,
    this.itemMetrics,
    this.heatmapData,
  });

  final KitchenMetrics? kitchenMetrics;
  final List<SpeedMetric>? speedMetrics;
  final OnTimeMetric? onTimeMetric;
  final List<SourceMetric>? sourceMetrics;
  final List<StaffMetric>? staffMetrics;
  final ItemMetrics? itemMetrics;
  final HeatmapData? heatmapData;

  StatsState copyWith({
    KitchenMetrics? Function()? kitchenMetrics,
    List<SpeedMetric>? Function()? speedMetrics,
    OnTimeMetric? Function()? onTimeMetric,
    List<SourceMetric>? Function()? sourceMetrics,
    List<StaffMetric>? Function()? staffMetrics,
    ItemMetrics? Function()? itemMetrics,
    HeatmapData? Function()? heatmapData,
  }) {
    return StatsState(
      kitchenMetrics:
          kitchenMetrics != null ? kitchenMetrics() : this.kitchenMetrics,
      speedMetrics:
          speedMetrics != null ? speedMetrics() : this.speedMetrics,
      onTimeMetric:
          onTimeMetric != null ? onTimeMetric() : this.onTimeMetric,
      sourceMetrics:
          sourceMetrics != null ? sourceMetrics() : this.sourceMetrics,
      staffMetrics:
          staffMetrics != null ? staffMetrics() : this.staffMetrics,
      itemMetrics:
          itemMetrics != null ? itemMetrics() : this.itemMetrics,
      heatmapData:
          heatmapData != null ? heatmapData() : this.heatmapData,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StatsState &&
          runtimeType == other.runtimeType &&
          kitchenMetrics == other.kitchenMetrics &&
          listEquals(speedMetrics, other.speedMetrics) &&
          onTimeMetric == other.onTimeMetric &&
          listEquals(sourceMetrics, other.sourceMetrics) &&
          listEquals(staffMetrics, other.staffMetrics) &&
          itemMetrics == other.itemMetrics &&
          heatmapData == other.heatmapData;

  @override
  int get hashCode => Object.hash(
        kitchenMetrics,
        speedMetrics != null ? Object.hashAll(speedMetrics!) : null,
        onTimeMetric,
        sourceMetrics != null ? Object.hashAll(sourceMetrics!) : null,
        staffMetrics != null ? Object.hashAll(staffMetrics!) : null,
        itemMetrics,
        heatmapData,
      );
}

class StatsViewModel extends Notifier<StatsState> {
  StatsViewModel({required StatsRepository statsRepository})
      : _statsRepository = statsRepository;

  final StatsRepository _statsRepository;
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  @override
  StatsState build() {
    ref.onDispose(_cancelSubscriptions);
    _subscribe();
    return const StatsState();
  }

  void _subscribe() {
    _subscriptions.addAll([
      _statsRepository.watchMetrics().listen((data) {
        state = state.copyWith(kitchenMetrics: () => data);
      }),
      _statsRepository.watchSpeedByType().listen((data) {
        state = state.copyWith(speedMetrics: () => data);
      }),
      _statsRepository.watchOnTimeMetrics().listen((data) {
        state = state.copyWith(onTimeMetric: () => data);
      }),
      _statsRepository.watchSourceMetrics().listen((data) {
        state = state.copyWith(sourceMetrics: () => data);
      }),
      _statsRepository.watchStaffMetrics().listen((data) {
        state = state.copyWith(staffMetrics: () => data);
      }),
      _statsRepository.watchItemMetrics().listen((data) {
        state = state.copyWith(itemMetrics: () => data);
      }),
      _statsRepository.watchHeatmap().listen((data) {
        state = state.copyWith(heatmapData: () => data);
      }),
    ]);
  }

  void _cancelSubscriptions() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    _subscriptions.clear();
  }
}

final statsViewModelProvider =
    NotifierProvider<StatsViewModel, StatsState>(() {
  throw UnimplementedError(
    'statsViewModelProvider must be overridden with a valid StatsRepository',
  );
});
