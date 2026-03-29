/// Domain entity representing an authenticated user.
///
/// This is decoupled from the API response model so the domain and
/// presentation layers never depend on serialization details.
class User {
  final int id;
  final String name;
  final String username;
  final String? avatarUrl;

  const User({
    required this.id,
    required this.name,
    required this.username,
    this.avatarUrl,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.name == name &&
        other.username == username &&
        other.avatarUrl == avatarUrl;
  }

  @override
  int get hashCode => Object.hash(id, name, username, avatarUrl);

  @override
  String toString() =>
      'User(id: $id, name: $name, username: $username, avatarUrl: $avatarUrl)';
}
