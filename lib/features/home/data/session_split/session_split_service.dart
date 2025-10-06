import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/session_split/session_split_repo.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_session_split_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_session_split.model.dart';

class SessionSplitService {
  final _sessionSplitRepo = SessionSplitRepository();
  ApiSessionSplitModel res = ApiSessionSplitModel();

  Future<ApiSessionSplitModel> split(PmSessionSplitModel model) async {
    final result = await _sessionSplitRepo.sessionSplit(model);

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
