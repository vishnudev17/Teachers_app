import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/notification/data/notification/notification_repository.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/api_models/api_read_a_user_notification_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_read_a_user_notification.dart';

class ReadANotificationService {
  final _notificationRepo = NotificationRespository();
  ApiReadAUserNotificationModel res = ApiReadAUserNotificationModel();

  Future<ApiReadAUserNotificationModel> read(
      PmReadAUserNotificationModel model) async {
    final result = await _notificationRepo.readAUserNotification(model);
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
