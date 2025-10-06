import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/updateFaculty/update_faculty_repo.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_faculty_by_id_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_update_faculty_model.dart';

class UpdateFacultyService {
  final _updateFacultyRepo = UpdateFacultyRepository();
  ApiGetFacultyByIdModel res = ApiGetFacultyByIdModel();

  Future<ApiGetFacultyByIdModel> update(PmUpdateFacultyModel model) async {
    final result = await _updateFacultyRepo.updateFaculty(model);
    if (result.isRight) {
      res = result.right;
      return res;
    } else {
      Error er = result.left;
      res.statusCode = er.statusCode;
      res.comment = er.error;
      return res;
    }
  }
}
