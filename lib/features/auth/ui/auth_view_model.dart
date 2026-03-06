import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/staff_user.dart';
import '../domain/repositories/auth_repository.dart';

class AuthState {
  const AuthState({
    this.pinEntry = '',
    this.pinError,
    this.loggedInUser,
    this.isLocked = true,
  });

  final String pinEntry;
  final String? pinError;
  final StaffUser? loggedInUser;
  final bool isLocked;

  AuthState copyWith({
    String? pinEntry,
    String? Function()? pinError,
    StaffUser? Function()? loggedInUser,
    bool? isLocked,
  }) {
    return AuthState(
      pinEntry: pinEntry ?? this.pinEntry,
      pinError: pinError != null ? pinError() : this.pinError,
      loggedInUser: loggedInUser != null ? loggedInUser() : this.loggedInUser,
      isLocked: isLocked ?? this.isLocked,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthState &&
          runtimeType == other.runtimeType &&
          pinEntry == other.pinEntry &&
          pinError == other.pinError &&
          loggedInUser == other.loggedInUser &&
          isLocked == other.isLocked;

  @override
  int get hashCode => Object.hash(pinEntry, pinError, loggedInUser, isLocked);
}

class AuthViewModel extends Notifier<AuthState> {
  AuthViewModel({required AuthRepository authRepository})
      : _authRepository = authRepository;

  final AuthRepository _authRepository;

  static const _maxPinLength = 4;

  @override
  AuthState build() => const AuthState();

  void pressKey(int digit) {
    if (state.pinEntry.length >= _maxPinLength) return;

    final newPin = state.pinEntry + digit.toString();
    state = state.copyWith(
      pinEntry: newPin,
      pinError: () => null,
    );

    if (newPin.length == _maxPinLength) {
      submit();
    }
  }

  void backspace() {
    if (state.pinEntry.isEmpty) return;
    state = state.copyWith(
      pinEntry: state.pinEntry.substring(0, state.pinEntry.length - 1),
      pinError: () => null,
    );
  }

  void clear() {
    state = state.copyWith(
      pinEntry: '',
      pinError: () => null,
    );
  }

  Future<void> submit() async {
    if (state.pinEntry.isEmpty) return;

    final user = await _authRepository.authenticate(state.pinEntry);
    if (user != null) {
      state = state.copyWith(
        pinEntry: '',
        pinError: () => null,
        loggedInUser: () => user,
        isLocked: false,
      );
    } else {
      state = state.copyWith(
        pinEntry: '',
        pinError: () => 'Invalid PIN',
      );
    }
  }

  void lock() {
    _authRepository.logout();
    state = const AuthState();
  }
}

final authViewModelProvider =
    NotifierProvider<AuthViewModel, AuthState>(() {
  throw UnimplementedError(
    'authViewModelProvider must be overridden with a valid AuthRepository',
  );
});
