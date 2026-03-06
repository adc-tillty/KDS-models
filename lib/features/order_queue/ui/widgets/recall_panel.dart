import 'package:flutter/material.dart';

import '../../domain/models/order.dart';

class RecallPanel extends StatelessWidget {
  const RecallPanel({
    super.key,
    required this.completedOrders,
    required this.onRecall,
    required this.onClose,
  });

  final List<Order> completedOrders;
  final ValueChanged<String> onRecall;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      top: 0,
      bottom: 0,
      width: 280,
      child: Material(
        elevation: 8,
        color: Theme.of(context).colorScheme.surface,
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Completed Orders',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  IconButton(
                    onPressed: onClose,
                    icon: const Icon(Icons.close),
                    iconSize: 20,
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            // Order list
            Expanded(
              child: completedOrders.isEmpty
                  ? const Center(child: Text('No completed orders'))
                  : ListView.builder(
                      itemCount: completedOrders.length,
                      itemBuilder: (context, index) {
                        final order = completedOrders[index];
                        return ListTile(
                          dense: true,
                          title: Text(order.shortId),
                          subtitle: Text(
                            '${order.type.value} | ${order.allItems.length} items',
                          ),
                          trailing: IconButton(
                            onPressed: () => onRecall(order.id),
                            icon: const Icon(Icons.undo),
                            tooltip: 'Recall',
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
