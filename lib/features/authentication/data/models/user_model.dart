import 'package:movies_app/features/authentication/domain/entities/user_entity.dart';

class UserModel extends UserEntity{
  UserModel({required super.name, required super.email, required super.uid});

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      name: map['name'],
      email: map['email'],
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
    };
  }

}