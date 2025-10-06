import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/login.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/user.dart';

class LoginRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/AuthServiceMobile/Login';
  Future<Either<Error, User>> login(Login model) async {
    Either<Error, Response> result =
        await _networkService.postRequest(path: url, body: model.toJson());
    if (result.isRight) {
      return Right(User.fromJson(result.right.body));
    }else{
      return Left(result.left);
    }
    
  }
}
