import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/notification/data/notification/notification_repository.dart';

import '../../model/models/notification.dart';

class NotificationController extends ChangeNotifier {
  List<BaseNotification> notificationList = [];
  NotificationRespository _repo = NotificationRespository();
  bool _isLoading = false;
  bool get getLoading => _isLoading;

  NotificationController() {
    getAllUnReadNotification();
  }

  Future getAllUnReadNotification() async {
    _isLoading = true;
    notifyListeners();

    var response = await _repo.getNotifications();
    if (response.isRight) {
      notificationList = response.right;
    } else {
      Fluttertoast.showToast(
          msg: response.left.error, toastLength: Toast.LENGTH_LONG);
    }

    _isLoading = false;
    notifyListeners();
  }

  refresNotificationData() {
    notificationList = [];
    _isLoading = false;
    getAllUnReadNotification();
  }
}
