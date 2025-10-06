import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/allowance/allowance_repo.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_all_allowance_types_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_types_model.dart';

class GetAllowanceTypesService {
  final _getAllowanceRepo = AllowanceRepository();
  ApiGetAllAllowanceTypesModel res = ApiGetAllAllowanceTypesModel();

  Future<List<AllowanceTypesModel>> get() async {
    List<AllowanceTypesModel> resultAdditionalTasks = [];
    final result = await _getAllowanceRepo.getAllAllowanceTypes();
    if (result.isRight) {
      res = result.right;
      if (res.content != null) {
        resultAdditionalTasks = res.content!;
      }
      return resultAdditionalTasks;
    } else {
      Error er = result.left;
      res.content = [];
      res.comment = er.error;
      return resultAdditionalTasks;
    }
  }
}
