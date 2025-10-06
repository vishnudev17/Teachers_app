import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/additional_task_repo.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_delete_additional_task_model.dart';
import '../../model/params_models/pm_delete_additional_task_model.dart';

class DeleteAdditionalTaskService {
  final _additionalTaskRepo = AdditionalTaskRepository();
  ApiDeleteAdditionalTaskModel res = ApiDeleteAdditionalTaskModel();

  Future<ApiDeleteAdditionalTaskModel> delete(
      PmDeleteAdditionalTaskModel model) async {
    final result = await _additionalTaskRepo.deleteAdditionalTask(model);
    if (result.isRight) {
      res = result.right;
      return res;
    } else {
      Error er = result.left;
      res.comment = er.error;
      return res;
    }
  }
}
