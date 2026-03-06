import '../models/staff_user.dart';

abstract interface class AuthRepository {
  Future<StaffUser?> authenticate(String pin);
  StaffUser? getCurrentUser();
  Future<void> logout();
}
