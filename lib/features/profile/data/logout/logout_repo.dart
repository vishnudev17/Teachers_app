import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_session_split_model.dart';

class LogoutRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/AuthServiceMobile/Logout';
  Future<Either<Error, ApiSessionSplitModel>> logout() async {
    Either<Error, Response> result =
        await _networkService.getRequest(path: url);
    if (result.isRight) {
      return Right(ApiSessionSplitModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
