import 'package:goethe_teachers_mobile_app/features/notification/model/models/notification.dart';
import 'package:goethe_teachers_mobile_app/features/notification/presentation/notification/notification_controller.dart';

class AcknowledgementExtraModel {
  NotificationController? notificationController;
  NotificationModel? notification;

  AcknowledgementExtraModel({
    this.notificationController,
    this.notification,
  });
}
