import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/api_models/api_read_a_user_notification_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/models/notification.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_read_a_user_notification.dart';

class NotificationRespository {
  final NetworkService _networkService = NetworkService();
  final String _path = '/UserServiceMobile/GetAllNotifications';
  String readAUserNotificationUrl = '/UserServiceMobile/ReadAUserNotification';

  Future<Either<Error, List<NotificationModel>>> getNotifications() async {
    final response = await _networkService.postRequest(path: _path, body: {});

    if (response.isRight) {
      // print(response.right.body);
      List<NotificationModel> notificationList = List<NotificationModel>.from(
          response.right.body['content']
              .map((json) => NotificationModel.fromJson(json)));
      return Right(notificationList);
    }
    //print(response.left.error);
    return Left(response.left);
  }

  Future<Either<Error, ApiReadAUserNotificationModel>> readAUserNotification(
      PmReadAUserNotificationModel model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: readAUserNotificationUrl, body: model.toJson());
    if (result.isRight) {
      return Right(ApiReadAUserNotificationModel.fromJson(result.right.body));
    } else {
      return Left(result.left);
    }
  }
}
