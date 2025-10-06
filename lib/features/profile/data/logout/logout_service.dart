import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_user_repo.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_session_split_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/logout/logout_repo.dart';

class LogoutService {
  final _getLogoutRepo = LogoutRepository();
  ApiSessionSplitModel res = ApiSessionSplitModel();

  Future<ApiSessionSplitModel> logout() async {
    final result = await _getLogoutRepo.logout();
    if (result.isRight) {
      res = result.right;
      await _mnLogoutUserMeta();
      return res;
    } else {
      Error er = result.left;
      res.statusCode = er.statusCode;
      res.comment = er.error;
      return res;
    }
  }

  Future<void> _mnLogoutUserMeta() async {
    AuthLocalUserRepo().clearData();
  }
}
