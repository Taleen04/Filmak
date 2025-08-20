import 'package:movies_app/features/authentication/domain/entities/user_entity.dart';

abstract class AuthRepo {
  Future<void> registerUser(UserEntity user, String password);
}