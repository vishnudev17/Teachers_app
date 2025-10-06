import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/api_models/api_confirmation_from_faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/api_models/api_get_batch_timetable_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_confirmation_from_faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_get_batch_timetable_model.dart';

class AcknowledgementRepository {
  final NetworkService _networkService = NetworkService();

  String getBatchTimeTableAgainstBatchIdAndTeacherIdUrl =
      '/CourseServiceMobile/GetBatchTimeTableAgainstBatchIdAndTeacherId';
  String confirmationFromFacultyUrl =
      '/CourseServiceMobile/ConfirmationFromFaculty';

  Future<Either<Error, ApiGetBatchTimeTableModel>> getBatchTimeTable(
      PmGetBatchTimeTableModel model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: getBatchTimeTableAgainstBatchIdAndTeacherIdUrl,
        body: model.toJson());
    if (result.isRight) {
      return Right(ApiGetBatchTimeTableModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }

  Future<Either<Error, ApiConfirmationFromFacultyModel>>
      setConfirmationFromFaculty(PmConfirmationFromFacultyModel model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: confirmationFromFacultyUrl, body: model.toJson());
    if (result.isRight) {
      return Right(ApiConfirmationFromFacultyModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
