import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_user_activities_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_user_activities_model.dart';

class GetUserActivitiesRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/CourseServiceMobile/GetUserActivitiesAgainstDateRange';
  Future<Either<Error, ApiGetUserActivitiesModel>>
      getUserActivitiesAgainstDateRange(PmGetUserActivitiesModel model) async {
    Either<Error, Response> result =
        await _networkService.postRequest(path: url, body: model.toJson());
    if (result.isRight) {
      return Right(ApiGetUserActivitiesModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
