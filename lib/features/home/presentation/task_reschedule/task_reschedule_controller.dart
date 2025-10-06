import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_user_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/user.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/get_available_teachers/get_available_teachers_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/session_split/session_split_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_available_teachers_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_session_split_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_available_teachers_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_session_split.model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/faculty_model.dart';

class TaskRescheduleController extends ChangeNotifier {
  List<FacultyModel> availableTeachers = <FacultyModel>[];
  List<FacultyModel> filteredAvailableTeachers = <FacultyModel>[];
  TimeTableModel timeTableDt = TimeTableModel();
  bool dataFetched = false;
  //user details and access token fetching
  AuthLocalUserRepo authLocalUserRepo = AuthLocalUserRepo();
  User? user;
  bool initialLoading = false;
  bool isLoading = false;

  _initialLoadingUpdate(bool value) {
    initialLoading = value;
    notifyListeners();
  }

  _isLoadingUpdate(bool value) {
    isLoading = value;
    notifyListeners();
  }

  TaskRescheduleController() {
    //setData();
  }

  setData() async {
    user = await authLocalUserRepo.getUser();
  }

  getAvailableTeachersData(TimeTableModel timeTableData) async {
    user = await authLocalUserRepo.getUser();
    timeTableDt = timeTableData;
    availableTeachers = [];
    if (!initialLoading) {
      _initialLoadingUpdate(true);
      PmGetAvailableTeachersModel model = PmGetAvailableTeachersModel(
        id: user?.userId,
        startDate: timeTableData.startDate,
        endDate: timeTableData.endDate,
      );
      try {
        ApiGetAvailableTeachersModel res =
            await GetAvailableTeachersService().get(model);
        availableTeachers = res.content!;
        filteredAvailableTeachers = res.content!;
        dataFetched = true;
      } catch (_) {
        dataFetched = true;
        _initialLoadingUpdate(false);
      }
      _initialLoadingUpdate(false);
    }
  }

  refreshState() {
    notifyListeners();
  }

  searchFaculty(String query) {
    filteredAvailableTeachers = search(query);
    notifyListeners();
  }

  List<FacultyModel> search(String query) {
    List<FacultyModel> data = [];
    try {
      for (var m in availableTeachers) {
        if ((m.firstName!.toLowerCase() + m.lastName!.toLowerCase())
            .replaceAll(' ', '')
            .contains(query.replaceAll(' ', '').toLowerCase())) {
          data.add(m);
        }
      }
    } catch (_) {}

    return data;
  }

  Future<bool> splitSession(PmSessionSplitModel model) async {
    _isLoadingUpdate(true);
    ApiSessionSplitModel res = await SessionSplitService().split(model);
    _isLoadingUpdate(false);
    if (res.content != null && res.content!.isNotEmpty) {
      Fluttertoast.showToast(
          msg: res.content ?? "Session splited successfully",
          toastLength: Toast.LENGTH_LONG);
      return true;
    } else {
      Fluttertoast.showToast(
          msg: res.comment!.isNotEmpty
              ? res.comment!
              : "Failed to split session",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
      return false;
    }
  }
}
