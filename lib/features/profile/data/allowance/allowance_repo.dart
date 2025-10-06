import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_all_allowance_types_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_allowance_history_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_insert_allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_create_allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_get_allowance_model.dart';

class AllowanceRepository {
  final NetworkService _networkService = NetworkService();

  String getAllowanceRequestByUserPaginatedUrl =
      '/CourseServiceMobile/GetAllowanceRequestByUserPaginated';
  String createAllowanceRequestUrl =
      "/CourseServiceMobile/CreateAllowanceRequest";
  String getAllAllowanceTypesUrl = "/CourseServiceMobile/GetAllAllowanceTypes";

  Future<Either<Error, ApiGetAllowancePaginatedModel>>
      getAllowanceByUserPaginated(PmGetAllowanceModel model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: getAllowanceRequestByUserPaginatedUrl, body: model.toJson());
    if (result.isRight) {
      return Right(ApiGetAllowancePaginatedModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }

  Future<Either<Error, ApiInsertAllowanceModel>> createAllowanceRequest(
      PmCreateAllowanceModel model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: createAllowanceRequestUrl, body: model.toJson());
    if (result.isRight) {
      return Right(ApiInsertAllowanceModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }

  Future<Either<Error, ApiGetAllAllowanceTypesModel>>
      getAllAllowanceTypes() async {
    Either<Error, Response> result =
        await _networkService.getRequest(path: getAllAllowanceTypesUrl);
    if (result.isRight) {
      return Right(ApiGetAllAllowanceTypesModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
