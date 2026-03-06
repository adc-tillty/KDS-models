import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'order_queue_view_model.dart';
import 'widgets/ticket_card.dart';
import 'widgets/recall_panel.dart';
import 'widgets/grid_settings_panel.dart';

class OrderQueueView extends ConsumerWidget {
  const OrderQueueView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(orderQueueViewModelProvider);
    final vm = ref.read(orderQueueViewModelProvider.notifier);

    return Stack(
      children: [
        Column(
          children: [
            // Pagination bar
            _PaginationBar(
              currentPage: state.currentPage,
              totalPages: state.totalPages,
              onPrev: vm.prevPage,
              onNext: vm.nextPage,
              onSettingsTap: vm.toggleSettings,
              onRecallTap: vm.toggleRecallPanel,
            ),
            // Order grid
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: state.gridCols,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.75,
                ),
                itemCount: state.pagedOrders.length,
                itemBuilder: (context, index) {
                  final order = state.pagedOrders[index];
                  return TicketCard(
                    order: order,
                    onBump: () => vm.bumpOrder(order.id),
                    onStart: () => vm.startOrder(order.id),
                    onStrike: (key) => vm.toggleStrike(order.id, key),
                  );
                },
              ),
            ),
          ],
        ),
        // Recall panel overlay
        if (state.showRecallPanel)
          RecallPanel(
            completedOrders: state.completedOrders,
            onRecall: (id) => vm.recallOrder(id),
            onClose: vm.toggleRecallPanel,
          ),
        // Grid settings panel overlay
        if (state.showSettings)
          GridSettingsPanel(
            cols: state.gridCols,
            rows: state.gridRows,
            onColsChanged: vm.setCols,
            onRowsChanged: vm.setRows,
            onClose: vm.toggleSettings,
          ),
      ],
    );
  }
}

class _PaginationBar extends StatelessWidget {
  const _PaginationBar({
    required this.currentPage,
    required this.totalPages,
    required this.onPrev,
    required this.onNext,
    required this.onSettingsTap,
    required this.onRecallTap,
  });

  final int currentPage;
  final int totalPages;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onSettingsTap;
  final VoidCallback onRecallTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          IconButton(
            onPressed: onRecallTap,
            icon: const Icon(Icons.history),
            tooltip: 'Recall',
          ),
          const Spacer(),
          IconButton(
            onPressed: currentPage > 0 ? onPrev : null,
            icon: const Icon(Icons.chevron_left),
          ),
          Text(
            '${currentPage + 1} / $totalPages',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          IconButton(
            onPressed: currentPage < totalPages - 1 ? onNext : null,
            icon: const Icon(Icons.chevron_right),
          ),
          const Spacer(),
          IconButton(
            onPressed: onSettingsTap,
            icon: const Icon(Icons.grid_view),
            tooltip: 'Grid settings',
          ),
        ],
      ),
    );
  }
}

final orderQueueViewModelProvider =
    NotifierProvider<OrderQueueViewModel, OrderQueueState>(() {
  throw UnimplementedError('Must be overridden with dependencies');
});
