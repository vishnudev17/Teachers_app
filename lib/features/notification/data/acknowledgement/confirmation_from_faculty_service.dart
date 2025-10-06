import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/notification/data/acknowledgement/acknowledgement_repo.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/api_models/api_confirmation_from_faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_confirmation_from_faculty_model.dart';

class ConfirmationFromFacultyService {
  final _acknowledgementRepo = AcknowledgementRepository();
  ApiConfirmationFromFacultyModel res = ApiConfirmationFromFacultyModel();

  Future<ApiConfirmationFromFacultyModel> confirm(
      PmConfirmationFromFacultyModel model) async {
    final result = await _acknowledgementRepo.setConfirmationFromFaculty(model);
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
