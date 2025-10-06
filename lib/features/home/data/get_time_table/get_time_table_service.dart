import 'package:goethe_teachers_mobile_app/features/home/data/get_time_table/get_time_table_repo.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_time_table_model.dart';

class GetTimeTableService {
  final _getTimeTableRepo = GetTimeTableRepository();
  ApiGetTimeTableModel res = ApiGetTimeTableModel();

  Future<List<TimeTableModel>> get(PmGetTimeTableModel model) async {
    List<TimeTableModel> resultTimeTables = [];
    final result = await _getTimeTableRepo
        .getTimeTableAgainstTeachersIdAndDateRange(model);
    if (result.isRight) {
      res = result.right;
      if (res.content != null) {
        resultTimeTables = res.content!;
      }
      return resultTimeTables;
    } else {
      return resultTimeTables;
    }
  }
}
