import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_user_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/user.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/delete_additional_task_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/get_user_activities/get_user_activities_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_delete_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_get_user_activities_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/batches_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_delete_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_get_user_activities_model.dart';
import 'package:intl/intl.dart';

class HomeController extends ChangeNotifier {
  String selectedDate = "";
  DateTime selectedDateFormat = DateTime.now();
  String userImage = "";
  PmGetUserActivitiesModel userActivityDataModel = PmGetUserActivitiesModel();
  PmGetTimeTableModel timeTableDataModel = PmGetTimeTableModel();

  //user details and access token fetching
  AuthLocalUserRepo authLocalUserRepo = AuthLocalUserRepo();
  User? user = User(
      gender: -1,
      dob: "",
      userType: -1,
      centerId: "",
      email: "",
      firstName: "",
      lastName: "",
      phoneNumber: "",
      userId: "");

  //time table
  List<TimeTableModel> allTimeTables = <TimeTableModel>[];
  List<TimeTableModel> currentTimeTables = <TimeTableModel>[];

  List<AdditionalTaskModel> alladditionalTasks = <AdditionalTaskModel>[];
  List<AdditionalTaskModel> currentadditionalTasks = <AdditionalTaskModel>[];

  List<BatchesModel> allBatches = <BatchesModel>[];

  List<String> timeTableDates = <String>[];
  bool initialLoading = false;
  bool isLoading = false;

  bool isButtonLoading = false;
  String currentTaskId = "";

  int tmtblPageCount = 0;
  int adTskPageCount = 0;
  int itemCount = 10;

  HomeController() {
    setData();
  }
  setData() async {
    user = await authLocalUserRepo.getUser();
    selectedDate = getFormattedDatefromDate(DateTime.now());
  }

  _getUserActivitiesData() async {
    _initialLoadingUpdate(true);
    try {
      //allTimeTables = await GetTimeTableService().get(timeTableDataModel);

      ApiGetUserActivitiesModel userActivityResponse =
          await GetUserActivitiesService().get(userActivityDataModel);
      if (userActivityResponse.content != null) {
        if (userActivityResponse.content!.batchTimeTableDetails != null) {
          allTimeTables = userActivityResponse.content!.batchTimeTableDetails!;
        }
        if (userActivityResponse.content!.additionalTasks != null) {
          alladditionalTasks = userActivityResponse.content!.additionalTasks!;
          currentadditionalTasks = [];
        }
      }
    } catch (_) {
      _initialLoadingUpdate(false);
    }
    _initialLoadingUpdate(false);
    await loadMoreData();
    notifyListeners();
  }

  _initialLoadingUpdate(bool value) {
    initialLoading = value;
    notifyListeners();
  }

  updateTimeTbListByDate(DateTime dt) async {
    user = await authLocalUserRepo.getUser();
    selectedDate = getFormattedDatefromDate(dt);
    selectedDateFormat = dt;
    timeTableDataModel = PmGetTimeTableModel(
        id: user?.userId,
        startDate: selectedDate,
        endDate: getFormattedDatefromDate(
            dt.add(const Duration(hours: 23, minutes: 59, seconds: 59))));
    userActivityDataModel = PmGetUserActivitiesModel(
        id: user?.userId,
        startDate: selectedDate,
        endDate: getFormattedDatefromDate(
            dt.add(const Duration(hours: 23, minutes: 59, seconds: 59))));
    await _getUserActivitiesData();
  }

  loadMoreData() async {
    isLoading = true;
    if (allTimeTables.length > currentTimeTables.length) {
      List<TimeTableModel> timeTables = allTimeTables
          .skip(tmtblPageCount * itemCount)
          .take(itemCount)
          .toList();
      if (timeTables.isNotEmpty) {
        currentTimeTables.addAll(timeTables);
        timeTableDates = getDateList();
        tmtblPageCount++;
      } else {
        // _paginateApiCall();
      }
    }
    //aditionalTask
    if (alladditionalTasks.length > currentadditionalTasks.length) {
      List<AdditionalTaskModel> additionalTasls = alladditionalTasks
          .skip(adTskPageCount * itemCount)
          .take(itemCount)
          .toList();
      if (additionalTasls.isNotEmpty) {
        currentadditionalTasks.addAll(additionalTasls);
        timeTableDates = getDateList();
        adTskPageCount++;
      } else {
        // _paginateApiCall();
      }
    }
    isLoading = false;
    notifyListeners();
  }

  List<String> getDateList() {
    List<String> timeTabledats = <String>[];
    List<String> additionalTaskdats = <String>[];
    List<String> userActivitydats = <String>[];
    try {
      for (var tmTB in currentTimeTables) {
        String dt = tmTB.startDate!.split("T").first;
        timeTabledats.add(dt);
      }
      timeTabledats = timeTabledats.toSet().toList();
//additional task
      for (var tmTB in currentadditionalTasks) {
        String dt = tmTB.startDate!.split("T").first;
        additionalTaskdats.add(dt);
      }
      additionalTaskdats = additionalTaskdats.toSet().toList();

      List<String> tempDates = []
        ..addAll(timeTabledats)
        ..addAll(additionalTaskdats);

      userActivitydats = tempDates.toSet().toList();
    } catch (_) {}
    return userActivitydats;
  }

  List<TimeTableModel> getTimeTableByDate(String date) {
    List<TimeTableModel> timeTb = <TimeTableModel>[];
    try {
      timeTb = currentTimeTables
          .where((e) => e.startDate!.startsWith(date))
          .toList();
    } catch (_) {}
    return timeTb;
  }

  List<AdditionalTaskModel> getAdditionalTaskByDate(String date) {
    List<AdditionalTaskModel> additionalTsk = <AdditionalTaskModel>[];
    try {
      additionalTsk = currentadditionalTasks
          .where((e) => e.startDate!.startsWith(date))
          .toList();
    } catch (_) {}
    return additionalTsk;
  }

  String getFormattedDatefromDate(DateTime dt) {
    String formattedDate = "";
    formattedDate = DateFormat("yyyy-MM-ddTHH:mm:ss.SSS'Z'").format(dt);
    return formattedDate;
  }

  String getDateStringToFormattedTime(String dtToFormat) {
    String formattedDate = "";
    try {
      DateTime dateValue = DateTime.parse(dtToFormat);
      formattedDate = DateFormat("jm").format(dateValue);
    } catch (_) {}

    return formattedDate;
  }

  _isButtonLoadingUpdate(bool value) {
    isButtonLoading = value;
    notifyListeners();
  }

  Future<bool> deleteAdditionalTask(PmDeleteAdditionalTaskModel model) async {
    _isButtonLoadingUpdate(true);
    ApiDeleteAdditionalTaskModel res =
        await DeleteAdditionalTaskService().delete(model);
    refreshHomeData();
    _isButtonLoadingUpdate(false);
    currentTaskId = "";
    if (res.content != null && res.content!.isNotEmpty) {
      Fluttertoast.showToast(
          msg: res.content ?? "Additional Task deleted Successfully",
          toastLength: Toast.LENGTH_LONG);
      return true;
    } else {
      Fluttertoast.showToast(
          msg: res.comment!.isNotEmpty
              ? res.comment!
              : "Failed to delete additonal task",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
      return false;
    }
  }

  resetHomeData() {
    allTimeTables = [];
    currentTimeTables = [];
    alladditionalTasks = [];
    currentadditionalTasks = [];
    allBatches = [];
    timeTableDates = [];
    tmtblPageCount = 0;
    adTskPageCount = 0;
  }

  refreshHomeData() {
    final DateFormat dtFormater = DateFormat('dd-MM-yyyy');
    allTimeTables = [];
    currentTimeTables = [];
    alladditionalTasks = [];
    currentadditionalTasks = [];
    allBatches = [];
    timeTableDates = [];
    tmtblPageCount = 0;
    adTskPageCount = 0;
    updateTimeTbListByDate(
        dtFormater.parse(dtFormater.format(DateTime.parse(selectedDate))));
  }
}
