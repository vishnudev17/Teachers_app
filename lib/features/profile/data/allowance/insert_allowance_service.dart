import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/allowance/allowance_repo.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_insert_allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_create_allowance_model.dart';

class InsertAllowanceService {
  final _getAllowanceRepo = AllowanceRepository();
  ApiInsertAllowanceModel res = ApiInsertAllowanceModel();

  Future<ApiInsertAllowanceModel> insert(PmCreateAllowanceModel model) async {
    final result = await _getAllowanceRepo.createAllowanceRequest(model);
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
