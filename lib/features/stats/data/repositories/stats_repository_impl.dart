import '../../domain/models/heatmap_data.dart';
import '../../domain/models/item_metrics.dart';
import '../../domain/models/kitchen_metrics.dart';
import '../../domain/models/on_time_metric.dart';
import '../../domain/models/source_metric.dart';
import '../../domain/models/speed_metric.dart';
import '../../domain/models/staff_metric.dart';
import '../../domain/repositories/stats_repository.dart';
import '../services/stats_service.dart';

class StatsRepositoryImpl implements StatsRepository {
  StatsRepositoryImpl({required StatsService statsService})
      : _statsService = statsService;

  final StatsService _statsService;

  @override
  Stream<KitchenMetrics> watchMetrics() => _statsService.watchMetrics();

  @override
  Stream<List<SpeedMetric>> watchSpeedByType() =>
      _statsService.watchSpeedByType();

  @override
  Stream<OnTimeMetric> watchOnTimeMetrics() =>
      _statsService.watchOnTimeMetrics();

  @override
  Stream<List<SourceMetric>> watchSourceMetrics() =>
      _statsService.watchSourceMetrics();

  @override
  Stream<List<StaffMetric>> watchStaffMetrics() =>
      _statsService.watchStaffMetrics();

  @override
  Stream<ItemMetrics> watchItemMetrics() => _statsService.watchItemMetrics();

  @override
  Stream<HeatmapData> watchHeatmap() => _statsService.watchHeatmap();
}
