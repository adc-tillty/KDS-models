import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'product_overview_view_model.dart';
import 'widgets/overview_settings_panel.dart';

class ProductOverviewView extends ConsumerWidget {
  const ProductOverviewView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productOverviewViewModelProvider);
    final vm = ref.read(productOverviewViewModelProvider.notifier);

    return Stack(
      children: [
        Column(
          children: [
            // Toolbar
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Text(
                    'Product Overview',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: vm.toggleSettings,
                    icon: const Icon(Icons.settings),
                  ),
                ],
              ),
            ),
            // Table header
            _TableHeader(timeslots: state.timeslots),
            // Product rows
            Expanded(
              child: ListView(
                children: [
                  for (final entry in state.groupedProducts.entries) ...[
                    if (entry.key.isNotEmpty)
                      _GroupHeader(label: entry.key),
                    for (final product in entry.value)
                      _ProductRow(
                        product: product,
                        slotCount: state.timeslotCount,
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
        if (state.showSettings)
          OverviewSettingsPanel(
            timeslotCount: state.timeslotCount,
            groupBy: state.groupBy,
            onTimeslotCountChanged: vm.setTimeslotCount,
            onGroupByChanged: vm.setGroupBy,
            onClose: vm.toggleSettings,
          ),
      ],
    );
  }
}

class _TableHeader extends StatelessWidget {
  const _TableHeader({required this.timeslots});

  final List timeslots;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Row(
        children: [
          const SizedBox(width: 160, child: Text('Product')),
          for (final slot in timeslots)
            Expanded(
              child: Center(
                child: Text(
                  slot.label,
                  style: TextStyle(
                    fontWeight:
                        slot.isCurrent ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          const SizedBox(width: 60, child: Center(child: Text('Total'))),
        ],
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class _ProductRow extends StatelessWidget {
  const _ProductRow({required this.product, required this.slotCount});

  final dynamic product; // ProductSlot
  final int slotCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: 160, child: Text(product.productName)),
          for (var i = 0; i < slotCount; i++)
            Expanded(
              child: Center(
                child: Text(
                  product.slotQuantities[i] > 0
                      ? '${product.slotQuantities[i]}'
                      : '-',
                  style: TextStyle(
                    fontWeight: product.slotQuantities[i] > 0
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: product.slotQuantities[i] > 0
                        ? null
                        : Colors.grey[600],
                  ),
                ),
              ),
            ),
          SizedBox(
            width: 60,
            child: Center(
              child: Text(
                '${product.total}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final productOverviewViewModelProvider =
    NotifierProvider<ProductOverviewViewModel, ProductOverviewState>(() {
  throw UnimplementedError('Must be overridden with dependencies');
});
