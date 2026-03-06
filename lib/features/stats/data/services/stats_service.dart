import '../../domain/models/heatmap_data.dart';
import '../../domain/models/item_metrics.dart';
import '../../domain/models/kitchen_metrics.dart';
import '../../domain/models/on_time_metric.dart';
import '../../domain/models/source_metric.dart';
import '../../domain/models/speed_metric.dart';
import '../../domain/models/staff_metric.dart';

class StatsService {
  /// Fetches live kitchen metrics from the backend.
  Stream<KitchenMetrics> watchMetrics() {
    // TODO: Implement with backend
    return const Stream.empty();
  }

  /// Fetches speed metrics grouped by order type.
  Stream<List<SpeedMetric>> watchSpeedByType() {
    // TODO: Implement with backend
    return const Stream.empty();
  }

  /// Fetches on-time performance metrics.
  Stream<OnTimeMetric> watchOnTimeMetrics() {
    // TODO: Implement with backend
    return const Stream.empty();
  }

  /// Fetches metrics grouped by order source.
  Stream<List<SourceMetric>> watchSourceMetrics() {
    // TODO: Implement with backend
    return const Stream.empty();
  }

  /// Fetches staff performance metrics.
  Stream<List<StaffMetric>> watchStaffMetrics() {
    // TODO: Implement with backend
    return const Stream.empty();
  }

  /// Fetches item-level metrics.
  Stream<ItemMetrics> watchItemMetrics() {
    // TODO: Implement with backend
    return const Stream.empty();
  }

  /// Fetches heatmap data for order volume by time.
  Stream<HeatmapData> watchHeatmap() {
    // TODO: Implement with backend
    return const Stream.empty();
  }
}
