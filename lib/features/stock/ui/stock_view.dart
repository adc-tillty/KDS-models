import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/stock_category.dart';
import '../domain/models/stock_item.dart';
import 'stock_view_model.dart';

class StockView extends ConsumerWidget {
  const StockView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(stockViewModelProvider);
    final vm = ref.read(stockViewModelProvider.notifier);
    final categories = state.filteredCategories;

    return Scaffold(
      appBar: AppBar(title: const Text('Stock')),
      body: Column(
        children: [
          // Summary cards
          _SummaryRow(
            total: state.totalProducts,
            inStock: state.inStockCount,
            lowStock: state.lowStockCount,
            soldOut: state.soldOutCount,
          ),

          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: vm.search,
            ),
          ),

          // Filter pills
          if (state.showFilters)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                children: [
                  for (final cat in state.categories)
                    FilterChip(
                      label: Text(cat.name),
                      selected: state.activeFilterCategory == cat.name,
                      onSelected: (_) => vm.setFilterCategory(
                        state.activeFilterCategory == cat.name
                            ? null
                            : cat.name,
                      ),
                    ),
                ],
              ),
            ),

          // Product list
          Expanded(
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, catIdx) {
                final category = categories[catIdx];
                return _CategorySection(
                  category: category,
                  catIndex: catIdx,
                  vm: vm,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.total,
    required this.inStock,
    required this.lowStock,
    required this.soldOut,
  });

  final int total;
  final int inStock;
  final int lowStock;
  final int soldOut;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _SummaryCard(label: 'Total', value: total, color: Colors.blue),
          _SummaryCard(label: 'In Stock', value: inStock, color: Colors.green),
          _SummaryCard(label: 'Low', value: lowStock, color: Colors.orange),
          _SummaryCard(label: 'Sold Out', value: soldOut, color: Colors.red),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            children: [
              Text(
                '$value',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(color: color, fontWeight: FontWeight.bold),
              ),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection({
    required this.category,
    required this.catIndex,
    required this.vm,
  });

  final StockCategory category;
  final int catIndex;
  final StockViewModel vm;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            category.name,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        for (var i = 0; i < category.items.length; i++)
          _StockItemTile(
            item: category.items[i],
            catIndex: catIndex,
            itemIndex: i,
            vm: vm,
          ),
      ],
    );
  }
}

class _StockItemTile extends StatelessWidget {
  const _StockItemTile({
    required this.item,
    required this.catIndex,
    required this.itemIndex,
    required this.vm,
  });

  final StockItem item;
  final int catIndex;
  final int itemIndex;
  final StockViewModel vm;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(item.name),
      subtitle: Wrap(
        spacing: 4,
        children: [
          for (final tag in item.tags)
            Chip(
              label: Text(tag),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: item.quantity > 0
                ? () => vm.adjustStock(catIndex, itemIndex, -1)
                : null,
          ),
          SizedBox(
            width: 32,
            child: Text(
              '${item.quantity}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => vm.adjustStock(catIndex, itemIndex, 1),
          ),
          Switch(
            value: item.isSoldOut,
            onChanged: (_) => vm.toggleSoldOut(catIndex, itemIndex),
          ),
        ],
      ),
    );
  }
}
