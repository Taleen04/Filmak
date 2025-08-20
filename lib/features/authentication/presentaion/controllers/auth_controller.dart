import 'package:movies_app/features/authentication/domain/repos/auth_repo.dart';

import '../../domain/entities/user_entity.dart';


class AuthController {
  final AuthRepo authRepo;

  AuthController(this.authRepo);

  Future<void> register(String name, String email, String password) async {
    final user = UserEntity(
      uid: '', 
      name: name,
      email: email,
    );
    await authRepo.registerUser(user, password);
  }
}
