import '../models/heatmap_data.dart';
import '../models/item_metrics.dart';
import '../models/kitchen_metrics.dart';
import '../models/on_time_metric.dart';
import '../models/source_metric.dart';
import '../models/speed_metric.dart';
import '../models/staff_metric.dart';

abstract interface class StatsRepository {
  Stream<KitchenMetrics> watchMetrics();
  Stream<List<SpeedMetric>> watchSpeedByType();
  Stream<OnTimeMetric> watchOnTimeMetrics();
  Stream<List<SourceMetric>> watchSourceMetrics();
  Stream<List<StaffMetric>> watchStaffMetrics();
  Stream<ItemMetrics> watchItemMetrics();
  Stream<HeatmapData> watchHeatmap();
}
