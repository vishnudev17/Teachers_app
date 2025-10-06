import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_user_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/user.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/data/acknowledgement/confirmation_from_faculty_service.dart';
import 'package:goethe_teachers_mobile_app/features/notification/data/notification/read_notification_service.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/api_models/api_confirmation_from_faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/api_models/api_read_a_user_notification_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/models/notification.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_confirmation_from_faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_get_batch_timetable_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_read_a_user_notification.dart';

import '../../data/acknowledgement/get_batch_time_table_service.dart';

class AcknowledgementController extends ChangeNotifier {
  bool initialLoading = false;
  bool isLoading = false;
  List<TimeTableModel> batchTimeTables = <TimeTableModel>[];
  AuthLocalUserRepo authLocalUserRepo = AuthLocalUserRepo();
  User? user;
  bool dataFetched = false;

  _initialLoadingUpdate(bool value) {
    initialLoading = value;
    notifyListeners();
  }

  _isLoadingUpdate(bool value) {
    isLoading = value;
    notifyListeners();
  }

  AcknowledgementController() {
    //setData();
  }

  setData(String batchId) async {
    user = await authLocalUserRepo.getUser();
    PmGetBatchTimeTableModel model =
        PmGetBatchTimeTableModel(firstId: batchId, secondId: user!.userId);
    _getBatchTimeTableData(model);
  }

  _getBatchTimeTableData(PmGetBatchTimeTableModel model) async {
    batchTimeTables = [];
    _initialLoadingUpdate(true);
    try {
      batchTimeTables = await GetBatchTimeTableService().get(model);
      dataFetched = true;
    } catch (_) {
      dataFetched = true;
      _initialLoadingUpdate(false);
    }
    _initialLoadingUpdate(false);
  }

  Future<bool> setConfirmation(PmConfirmationFromFacultyModel model,
      NotificationModel notification) async {
    _isLoadingUpdate(true);
    ApiConfirmationFromFacultyModel res =
        await ConfirmationFromFacultyService().confirm(model);
    _isLoadingUpdate(false);
    if (res.statusCode == 200 && res.content != null) {
      bool readSuccess = await readNotification(
          PmReadAUserNotificationModel(id: notification.id));
      Fluttertoast.showToast(
          msg: res.comment!.isNotEmpty && readSuccess
              ? res.comment!
              : "Acknowledged Successfully",
          toastLength: Toast.LENGTH_LONG);
      return readSuccess ? true : false;
    } else {
      Fluttertoast.showToast(
          msg: res.comment!.isNotEmpty ? res.comment! : "Failed to Acknowledge",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
      return false;
    }
  }

  Future<bool> readNotification(PmReadAUserNotificationModel model) async {
    ApiReadAUserNotificationModel res =
        await ReadANotificationService().read(model);
    if (res.statusCode == 200 && res.content != null) {
      return true;
    } else {
      return false;
    }
  }
}
