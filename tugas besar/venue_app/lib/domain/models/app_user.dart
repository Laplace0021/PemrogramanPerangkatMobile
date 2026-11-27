class AppUser {
  final String id;
  final String name;
  final String username;
  final String role; // 'user' atau 'admin'

  const AppUser({
    required this.id,
    required this.name,
    required this.username,
    required this.role,
  });

  bool get isAdmin => role == 'admin';
}
