import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/get_available_teachers/get_available_teachers_repo.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_available_teachers_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_available_teachers_model.dart';

class GetAvailableTeachersService {
  final _getAvailableTeachersRepo = GetAvailableTeachersRepository();
  ApiGetAvailableTeachersModel res = ApiGetAvailableTeachersModel();

  Future<ApiGetAvailableTeachersModel> get(
      PmGetAvailableTeachersModel model) async {
    final result = await _getAvailableTeachersRepo
        .getAvailableTeacherIdsAgainstDateRange(model);
    if (result.isRight) {
      res = result.right;

      return res;
    } else {
      Error er = result.left;
      res.statusCode = er.statusCode;
      res.content = [];
      res.comment = er.error;
      return res;
    }
  }
}
