import 'package:flutter/material.dart';

import '../../domain/repositories/product_overview_repository.dart';

class OverviewSettingsPanel extends StatelessWidget {
  const OverviewSettingsPanel({
    super.key,
    required this.timeslotCount,
    required this.groupBy,
    required this.onTimeslotCountChanged,
    required this.onGroupByChanged,
    required this.onClose,
  });

  final int timeslotCount;
  final GroupByMode groupBy;
  final ValueChanged<int> onTimeslotCountChanged;
  final ValueChanged<GroupByMode> onGroupByChanged;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      top: 0,
      bottom: 0,
      width: 260,
      child: Material(
        elevation: 8,
        color: Theme.of(context).colorScheme.surface,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Overview Settings',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  IconButton(
                    onPressed: onClose,
                    icon: const Icon(Icons.close),
                    iconSize: 20,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Timeslots: $timeslotCount',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Slider(
                value: timeslotCount.toDouble(),
                min: 1,
                max: 12,
                divisions: 11,
                onChanged: (v) => onTimeslotCountChanged(v.toInt()),
              ),
              const SizedBox(height: 16),
              Text(
                'Group by',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              SegmentedButton<GroupByMode>(
                segments: const [
                  ButtonSegment(
                    value: GroupByMode.none,
                    label: Text('None'),
                  ),
                  ButtonSegment(
                    value: GroupByMode.category,
                    label: Text('Category'),
                  ),
                  ButtonSegment(
                    value: GroupByMode.course,
                    label: Text('Course'),
                  ),
                ],
                selected: {groupBy},
                onSelectionChanged: (s) => onGroupByChanged(s.first),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
