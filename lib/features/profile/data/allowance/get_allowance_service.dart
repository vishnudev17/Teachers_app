import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/allowance/allowance_repo.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_allowance_history_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_get_allowance_model.dart';

class GetAllowanceService {
  final _getAllowanceRepo = AllowanceRepository();
  ApiGetAllowancePaginatedModel res = ApiGetAllowancePaginatedModel();

  Future<List<AllowanceModel>> get(PmGetAllowanceModel model) async {
    List<AllowanceModel> resultAllowances = [];
    final result = await _getAllowanceRepo.getAllowanceByUserPaginated(model);
    if (result.isRight) {
      res = result.right;
      if (res.content != null) {
        resultAllowances = res.content!;
      }
      return resultAllowances;
    } else {
      Error er = result.left;
      res.content = [];
      res.comment = er.error;
      return resultAllowances;
    }
  }
}
