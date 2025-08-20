import 'package:movies_app/features/authentication/data/data_sources/auth_remote_data_source.dart';
import 'package:movies_app/features/authentication/data/models/user_model.dart';
import 'package:movies_app/features/authentication/domain/entities/user_entity.dart';
import 'package:movies_app/features/authentication/domain/repos/auth_repo.dart';

class AuthRepoImpl  implements AuthRepo{
 final AuthRemoteDataSource remoteDataSource;

  AuthRepoImpl({required this.remoteDataSource});
  @override
  Future<void> registerUser(UserEntity user, String password)async {
   final model=UserModel(name: user.name, email: user.email, uid: user.uid);
   await remoteDataSource.registerUser(model, password);
  }

}