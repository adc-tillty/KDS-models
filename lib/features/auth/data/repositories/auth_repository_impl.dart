import '../../domain/models/staff_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../services/auth_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required AuthService authService})
      : _authService = authService;

  final AuthService _authService;
  StaffUser? _currentUser;

  @override
  Future<StaffUser?> authenticate(String pin) async {
    final user = await _authService.validatePin(pin);
    if (user != null) {
      _currentUser = user;
    }
    return user;
  }

  @override
  StaffUser? getCurrentUser() => _currentUser;

  @override
  Future<void> logout() async {
    _currentUser = null;
  }
}
