import 'package:flutter/material.dart';

import '../../domain/models/heatmap_data.dart';

class HeatmapChart extends StatelessWidget {
  const HeatmapChart({super.key, required this.data});

  final HeatmapData data;

  @override
  Widget build(BuildContext context) {
    if (data.grid.isEmpty) return const SizedBox.shrink();

    final maxValue = data.grid
        .expand((row) => row)
        .fold<int>(1, (a, b) => a > b ? a : b);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Heatmap', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Table(
          defaultColumnWidth: const IntrinsicColumnWidth(),
          children: [
            // Header row with slot labels
            TableRow(
              children: [
                const SizedBox.shrink(),
                ...data.slotLabels.map((label) => Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(label, style: const TextStyle(fontSize: 10)),
                    )),
              ],
            ),
            // Data rows
            for (var i = 0; i < data.grid.length; i++)
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text(
                      '${data.hours[i]}:00',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                  ...data.grid[i].map((value) {
                    final intensity = value / maxValue;
                    return Container(
                      width: 24,
                      height: 24,
                      margin: const EdgeInsets.all(1),
                      color: Colors.deepOrange.withValues(alpha: intensity),
                    );
                  }),
                ],
              ),
          ],
        ),
      ],
    );
  }
}
