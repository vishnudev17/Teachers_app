import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_available_teachers_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_available_teachers_model.dart';

class GetAvailableTeachersRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/UserServiceMobile/GetAvailableTeacherIdsAgainstDateRange';
  Future<Either<Error, ApiGetAvailableTeachersModel>>
      getAvailableTeacherIdsAgainstDateRange(
          PmGetAvailableTeachersModel model) async {
    Either<Error, Response> result =
        await _networkService.postRequest(path: url, body: model.toJson());
    if (result.isRight) {
      return Right(ApiGetAvailableTeachersModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
