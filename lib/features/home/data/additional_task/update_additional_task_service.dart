import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/additional_task_repo.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_update_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import '../../model/api_models/api_insert_additional_task_model.dart';

class UpdateAdditionalTaskService {
  final _additionalTaskRepo = AdditionalTaskRepository();
  ApiInsertAdditionalTaskModel res = ApiInsertAdditionalTaskModel();

  Future<ApiInsertAdditionalTaskModel> update(
      PmUpdateAdditionalTaskModel model) async {
    final result = await _additionalTaskRepo.updateAdditionalTask(model);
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
