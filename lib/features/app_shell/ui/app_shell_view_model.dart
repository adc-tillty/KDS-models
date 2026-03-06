import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';

enum AppMode {
  orders,
  overview,
  stock,
  stats,
}

class AppShellState {
  const AppShellState({
    this.currentMode = AppMode.orders,
    required this.currentTime,
    this.activeOrderCount = 0,
  });

  final AppMode currentMode;
  final DateTime currentTime;
  final int activeOrderCount;

  AppShellState copyWith({
    AppMode? currentMode,
    DateTime? currentTime,
    int? activeOrderCount,
  }) {
    return AppShellState(
      currentMode: currentMode ?? this.currentMode,
      currentTime: currentTime ?? this.currentTime,
      activeOrderCount: activeOrderCount ?? this.activeOrderCount,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppShellState &&
          runtimeType == other.runtimeType &&
          currentMode == other.currentMode &&
          currentTime == other.currentTime &&
          activeOrderCount == other.activeOrderCount;

  @override
  int get hashCode => Object.hash(currentMode, currentTime, activeOrderCount);
}

class AppShellViewModel extends Notifier<AppShellState> {
  @override
  AppShellState build() {
    final ticker = ref.watch(tickerProvider);
    final currentTime = ticker.valueOrNull ?? DateTime.now();

    return AppShellState(currentTime: currentTime);
  }

  void switchMode(AppMode mode) {
    state = state.copyWith(currentMode: mode);
  }
}

final appShellViewModelProvider =
    NotifierProvider<AppShellViewModel, AppShellState>(
  AppShellViewModel.new,
);
