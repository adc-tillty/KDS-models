import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../auth/ui/auth_view_model.dart';
import '../../order_queue/ui/order_queue_view.dart';
import '../../product_overview/ui/product_overview_view.dart';
import '../../stats/ui/stats_view.dart';
import '../../stock/ui/stock_view.dart';
import 'app_shell_view_model.dart';

class AppShellView extends ConsumerWidget {
  const AppShellView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shellState = ref.watch(appShellViewModelProvider);
    final viewModel = ref.read(appShellViewModelProvider.notifier);
    final clockFormat = DateFormat('HH:mm:ss');

    return Scaffold(
      body: Column(
        children: [
          // Top bar
          Container(
            height: 56,
            color: Theme.of(context).appBarTheme.backgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // Logo placeholder
                const Text(
                  'KDS',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 32),

                // Mode switcher
                for (final mode in AppMode.values)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _ModeButton(
                      label: mode.name.toUpperCase(),
                      isActive: shellState.currentMode == mode,
                      onPressed: () => viewModel.switchMode(mode),
                    ),
                  ),

                const Spacer(),

                // Clock display
                Text(
                  clockFormat.format(shellState.currentTime),
                  style: const TextStyle(
                    fontSize: 20,
                    fontFamily: 'monospace',
                  ),
                ),
                const SizedBox(width: 16),

                // Lock button
                IconButton(
                  onPressed: () =>
                      ref.read(authViewModelProvider.notifier).lock(),
                  icon: const Icon(Icons.lock_outline),
                  tooltip: 'Lock',
                ),
              ],
            ),
          ),

          // Content area
          Expanded(
            child: _buildContent(shellState.currentMode),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(AppMode mode) {
    switch (mode) {
      case AppMode.orders:
        return const OrderQueueView();
      case AppMode.overview:
        return const ProductOverviewView();
      case AppMode.stock:
        return const StockView();
      case AppMode.stats:
        return const StatsView();
    }
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.isActive,
    required this.onPressed,
  });

  final String label;
  final bool isActive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: isActive ? Colors.white : Colors.white54,
        backgroundColor:
            isActive ? Colors.white.withValues(alpha: 0.15) : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      child: Text(label),
    );
  }
}
