import 'package:goethe_teachers_mobile_app/features/profile/data/get_faculty/get_faculty_repo.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_faculty_by_id_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_get_faculty_model.dart';

class GetFacultyService {
  final _getFacultyRepo = GetFacultyRepository();
  ApiGetFacultyByIdModel res = ApiGetFacultyByIdModel();

  Future<FacultyModel> get(PmGetFacultyByIdModel model) async {
    FacultyModel resultFaculty = FacultyModel();
    final result = await _getFacultyRepo.getFacultyById(model);
    if (result.isRight) {
      res = result.right;
      if (res.content != null) {
        resultFaculty = res.content!;
      }
      return resultFaculty;
    } else {
      return resultFaculty;
    }
  }
}
