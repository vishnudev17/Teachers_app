import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/additional_task_repo.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_all_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_type_model.dart';

class GetAdditionalTaskService {
  final _getAdditionalTaskRepo = AdditionalTaskRepository();
  ApiGetAllAdditionalTaskModel res = ApiGetAllAdditionalTaskModel();

  Future<List<AdditionalTaskTypeModel>> get() async {
    List<AdditionalTaskTypeModel> resultAdditionalTasks = [];
    final result = await _getAdditionalTaskRepo.getAllAdditionalTaskSetting();
    if (result.isRight) {
      res = result.right;
      if (res.content != null) {
        resultAdditionalTasks = res.content!;
      }
      return resultAdditionalTasks;
    } else {
      Error er = result.left;
      res.statusCode = er.statusCode;
      res.comment = er.error;
      res.content = [];
      return resultAdditionalTasks;
    }
  }
}
