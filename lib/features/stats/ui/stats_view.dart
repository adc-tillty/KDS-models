import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'stats_view_model.dart';
import 'widgets/heatmap.dart';
import 'widgets/metric_card.dart';
import 'widgets/source_chart.dart';
import 'widgets/speed_table.dart';
import 'widgets/top_items_chart.dart';

class StatsView extends ConsumerWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Kitchen overview cards
            if (stats.kitchenMetrics case final metrics?)
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  MetricCard(label: 'Pending', value: '${metrics.pending}'),
                  MetricCard(
                    label: 'In Progress',
                    value: '${metrics.inProgress}',
                  ),
                  MetricCard(
                    label: 'Completed',
                    value: '${metrics.completed}',
                  ),
                  MetricCard(label: 'Total', value: '${metrics.total}'),
                  MetricCard(
                    label: 'Throughput',
                    value: metrics.throughput.toStringAsFixed(1),
                  ),
                ],
              ),
            const SizedBox(height: 24),

            // Speed metrics table
            if (stats.speedMetrics case final speedMetrics?)
              SpeedTable(metrics: speedMetrics),
            const SizedBox(height: 24),

            // On-time metrics
            if (stats.onTimeMetric case final onTime?)
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  MetricCard(label: 'Early', value: '${onTime.early}'),
                  MetricCard(label: 'On Time', value: '${onTime.onTime}'),
                  MetricCard(label: 'Late', value: '${onTime.late}'),
                  MetricCard(
                    label: 'On-Time Rate',
                    value: '${(onTime.onTimeRate * 100).toStringAsFixed(1)}%',
                  ),
                ],
              ),
            const SizedBox(height: 24),

            // Source chart
            if (stats.sourceMetrics case final sourceMetrics?)
              SourceChart(metrics: sourceMetrics),
            const SizedBox(height: 24),

            // Top items chart
            if (stats.itemMetrics case final itemMetrics?)
              TopItemsChart(metrics: itemMetrics),
            const SizedBox(height: 24),

            // Heatmap
            if (stats.heatmapData case final heatmap?)
              HeatmapChart(data: heatmap),
          ],
        ),
      ),
    );
  }
}
