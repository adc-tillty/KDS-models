import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/kds_theme.dart';
import 'features/app_shell/ui/app_shell_view.dart';
import 'features/auth/ui/auth_view.dart';
import 'features/auth/ui/auth_view_model.dart';

class KdsApp extends StatelessWidget {
  const KdsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'KDS',
        debugShowCheckedModeBanner: false,
        theme: KdsTheme.darkTheme(),
        home: const _AuthGate(),
      ),
    );
  }
}

class _AuthGate extends ConsumerWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLocked = ref.watch(
      authViewModelProvider.select((state) => state.isLocked),
    );

    return Stack(
      children: [
        const AppShellView(),
        if (isLocked)
          const Positioned.fill(
            child: PinLoginView(),
          ),
      ],
    );
  }
}
