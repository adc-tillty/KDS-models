import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_view_model.dart';

class PinLoginView extends ConsumerWidget {
  const PinLoginView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authViewModelProvider);
    final viewModel = ref.read(authViewModelProvider.notifier);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // PIN dot indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                final isFilled = index < authState.pinEntry.length;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(
                    isFilled ? Icons.circle : Icons.circle_outlined,
                    size: 24,
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),

            // Error display
            if (authState.pinError != null)
              Text(
                authState.pinError!,
                style: const TextStyle(color: Colors.red),
              ),
            const SizedBox(height: 24),

            // Number pad
            ...List.generate(3, (row) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (col) {
                  final digit = row * 3 + col + 1;
                  return _PinButton(
                    digit: digit,
                    onPressed: () => viewModel.pressKey(digit),
                  );
                }),
              );
            }),

            // Bottom row: backspace, 0, clear
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: viewModel.backspace,
                  icon: const Icon(Icons.backspace_outlined),
                ),
                _PinButton(
                  digit: 0,
                  onPressed: () => viewModel.pressKey(0),
                ),
                IconButton(
                  onPressed: viewModel.clear,
                  icon: const Icon(Icons.clear),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PinButton extends StatelessWidget {
  const _PinButton({
    required this.digit,
    required this.onPressed,
  });

  final int digit;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(
          '$digit',
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
