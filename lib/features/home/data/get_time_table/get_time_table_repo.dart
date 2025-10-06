import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_time_table_model.dart';

class GetTimeTableRepository {
  final NetworkService _networkService = NetworkService();
  String url = '/CourseServiceMobile/GetTimeTableAgainstTeacherIdAndDateRage';
  Future<Either<Error, ApiGetTimeTableModel>>
      getTimeTableAgainstTeachersIdAndDateRange(
          PmGetTimeTableModel model) async {
    Either<Error, Response> result =
        await _networkService.postRequest(path: url, body: model.toJson());
    if (result.isRight) {
      return Right(ApiGetTimeTableModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
