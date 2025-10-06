import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/additional_task_repo.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_insert_additional_task_model.dart';

import '../../model/params_models/pm_insert_additional_task_model.dart';

class InsertAdditionalTaskService {
  final _additionalTaskRepo = AdditionalTaskRepository();
  ApiInsertAdditionalTaskModel res = ApiInsertAdditionalTaskModel();

  Future<ApiInsertAdditionalTaskModel> insert(
      PmInsertAdditionalTaskModel model) async {
    final result = await _additionalTaskRepo.insertAdditionalTask(model);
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
