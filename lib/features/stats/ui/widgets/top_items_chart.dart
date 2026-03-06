import 'package:flutter/material.dart';

import '../../domain/models/item_metrics.dart';

class TopItemsChart extends StatelessWidget {
  const TopItemsChart({super.key, required this.metrics});

  final ItemMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final topItems = metrics.topItems;
    if (topItems.isEmpty) return const SizedBox.shrink();

    final maxCount =
        topItems.fold<int>(1, (a, e) => a > e.value ? a : e.value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Top Items', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ...topItems.map((entry) {
          final fraction = entry.value / maxCount;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text(entry.key, overflow: TextOverflow.ellipsis),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: fraction,
                    child: Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.secondary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text('${entry.value}'),
              ],
            ),
          );
        }),
      ],
    );
  }
}
