class UserEntity {
  final String name;
  final String email;
  final String uid;

  UserEntity({required this.name, required this.email, required this.uid});

  UserEntity copyWith({
    String? name,
    String? email,
    String? uid,
  }) {
    return UserEntity(
      name: name ?? this.name,
      email: email ?? this.email,
      uid: uid ?? this.uid,
    );
  }
}
