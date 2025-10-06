import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/data/acknowledgement/acknowledgement_repo.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/api_models/api_get_batch_timetable_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_get_batch_timetable_model.dart';

class GetBatchTimeTableService {
  final _acknowledgementRepo = AcknowledgementRepository();
  ApiGetBatchTimeTableModel res = ApiGetBatchTimeTableModel();

  Future<List<TimeTableModel>> get(PmGetBatchTimeTableModel model) async {
    List<TimeTableModel> resultAdditionalTasks = [];
    final result = await _acknowledgementRepo.getBatchTimeTable(model);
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
