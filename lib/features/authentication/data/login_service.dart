import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_token_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_user_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/login_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/login.dart';

import '../model/user.dart';

class LoginService {
  final _loginRepo = LoginRepository();
  final _authTokenRepo = AuthLocalTokenRepo();
  final _authUserRepo = AuthLocalUserRepo();

  Future<Either<Error, bool>> login(Login model) async {
    final result = await _loginRepo.login(model);
    if (result.isRight) {
      User user = result.right;
      await _authUserRepo.saveUserInfo(user);
      await _authTokenRepo.saveTokens(user.token!);
      return const Right(true);
    } else {
      return Left(result.left);
    }
  }
}
