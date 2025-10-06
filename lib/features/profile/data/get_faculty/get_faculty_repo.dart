import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_faculty_by_id_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_get_faculty_model.dart';

class GetFacultyRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/UserServiceMobile/GetFacultyById';
  Future<Either<Error, ApiGetFacultyByIdModel>> getFacultyById(
      PmGetFacultyByIdModel model) async {
    Either<Error, Response> result =
        await _networkService.postRequest(path: url, body: model.toJson());
    if (result.isRight) {
      return Right(ApiGetFacultyByIdModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
