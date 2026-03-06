import 'package:flutter/material.dart';

class GridSettingsPanel extends StatelessWidget {
  const GridSettingsPanel({
    super.key,
    required this.cols,
    required this.rows,
    required this.onColsChanged,
    required this.onRowsChanged,
    required this.onClose,
  });

  final int cols;
  final int rows;
  final ValueChanged<int> onColsChanged;
  final ValueChanged<int> onRowsChanged;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      top: 0,
      bottom: 0,
      width: 240,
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
                    'Grid Settings',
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
              Text('Columns: $cols',
                  style: Theme.of(context).textTheme.bodyMedium),
              Slider(
                value: cols.toDouble(),
                min: 1,
                max: 8,
                divisions: 7,
                onChanged: (v) => onColsChanged(v.toInt()),
              ),
              const SizedBox(height: 16),
              Text('Rows: $rows',
                  style: Theme.of(context).textTheme.bodyMedium),
              Slider(
                value: rows.toDouble(),
                min: 1,
                max: 6,
                divisions: 5,
                onChanged: (v) => onRowsChanged(v.toInt()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
