import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_delete_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_all_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_insert_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_delete_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_insert_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_update_additional_task_model.dart';

class AdditionalTaskRepository {
  final NetworkService _networkService = NetworkService();

  String getAllAdditionalTaskSettingUrl =
      '/CourseServiceMobile/GetAllAdditionalTaskSetting';
  String insertAdditionalTaskUrl = '/CourseServiceMobile/InsertAdditionalTask';
  String deleteAdditionalTaskUrl = '/CourseServiceMobile/DeleteAdditionalTask';
  String updateAdditionalTaskUrl = '/CourseServiceMobile/UpdateAdditionalTask';

  Future<Either<Error, ApiGetAllAdditionalTaskModel>>
      getAllAdditionalTaskSetting() async {
    Either<Error, Response> result =
        await _networkService.getRequest(path: getAllAdditionalTaskSettingUrl);
    if (result.isRight) {
      return Right(ApiGetAllAdditionalTaskModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }

  Future<Either<Error, ApiInsertAdditionalTaskModel>> insertAdditionalTask(
      PmInsertAdditionalTaskModel model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: insertAdditionalTaskUrl, body: model.toJson());
    if (result.isRight) {
      return Right(ApiInsertAdditionalTaskModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }

  Future<Either<Error, ApiDeleteAdditionalTaskModel>> deleteAdditionalTask(
      PmDeleteAdditionalTaskModel model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: deleteAdditionalTaskUrl, body: model.toJson());
    if (result.isRight) {
      return Right(ApiDeleteAdditionalTaskModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }

  Future<Either<Error, ApiInsertAdditionalTaskModel>> updateAdditionalTask(
      PmUpdateAdditionalTaskModel model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: updateAdditionalTaskUrl, body: model.toJson());
    if (result.isRight) {
      return Right(ApiInsertAdditionalTaskModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
