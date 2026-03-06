enum StaffRole {
  manager,
  chef,
  lineCook,
}

class StaffUser {
  const StaffUser({
    required this.name,
    required this.pin,
    required this.role,
  });

  final String name;
  final String pin;
  final StaffRole role;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StaffUser &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          pin == other.pin &&
          role == other.role;

  @override
  int get hashCode => Object.hash(name, pin, role);

  @override
  String toString() => 'StaffUser(name: $name, role: $role)';
}
