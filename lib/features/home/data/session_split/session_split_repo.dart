import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_session_split_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_session_split.model.dart';

class SessionSplitRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/CourseServiceMobile/SessionSplit';
  Future<Either<Error, ApiSessionSplitModel>> sessionSplit(
      PmSessionSplitModel model) async {
    Either<Error, Response> result =
        await _networkService.postRequest(path: url, body: model.toJson());
    if (result.isRight) {
      return Right(ApiSessionSplitModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
