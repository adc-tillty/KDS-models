import 'package:flutter/material.dart';

import '../../domain/models/source_metric.dart';

class SourceChart extends StatelessWidget {
  const SourceChart({super.key, required this.metrics});

  final List<SourceMetric> metrics;

  @override
  Widget build(BuildContext context) {
    if (metrics.isEmpty) return const SizedBox.shrink();

    final maxCount =
        metrics.fold<int>(1, (a, m) => a > m.count ? a : m.count);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('By Source', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ...metrics.map((m) {
          final fraction = m.count / maxCount;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 80,
                  child: Text(m.name, overflow: TextOverflow.ellipsis),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: fraction,
                    child: Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text('${m.count}'),
              ],
            ),
          );
        }),
      ],
    );
  }
}
