import 'package:flutter/material.dart';

import '../../domain/models/speed_metric.dart';

class SpeedTable extends StatelessWidget {
  const SpeedTable({super.key, required this.metrics});

  final List<SpeedMetric> metrics;

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes;
    final seconds = d.inSeconds.remainder(60);
    return '${minutes}m ${seconds}s';
  }

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: const [
        DataColumn(label: Text('Type')),
        DataColumn(label: Text('Reaction')),
        DataColumn(label: Text('Prep')),
        DataColumn(label: Text('Total')),
        DataColumn(label: Text('Orders'), numeric: true),
      ],
      rows: metrics.map((m) {
        return DataRow(cells: [
          DataCell(Text(m.orderType)),
          DataCell(Text(_formatDuration(m.reactionTime))),
          DataCell(Text(_formatDuration(m.prepTime))),
          DataCell(Text(_formatDuration(m.totalTime))),
          DataCell(Text('${m.orderCount}')),
        ]);
      }).toList(),
    );
  }
}
