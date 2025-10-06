import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_user_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/user.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/get_additional_task_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/insert_additional_task_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/update_additional_task_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_insert_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_type_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_update_additional_task_model.dart';

import '../../model/params_models/pm_insert_additional_task_model.dart';

class AddNewTaskController extends ChangeNotifier {
  List<AdditionalTaskTypeModel> additionalTasks = <AdditionalTaskTypeModel>[];
  AuthLocalUserRepo authLocalUserRepo = AuthLocalUserRepo();
  User? user;
  bool initialLoading = false;
  bool isLoading = false;
  bool isNoOfPapersNeeded = false;
  bool isEditDataFetched = false;

  _initialLoadingUpdate(bool value) {
    initialLoading = value;
    notifyListeners();
  }

  _isLoadingUpdate(bool value) {
    isLoading = value;
    notifyListeners();
  }

  AddNewTaskController() {
    setData();
  }

  setData() async {
    user = await authLocalUserRepo.getUser();
    _getAdditionalTaskData();
  }

  _getAdditionalTaskData() async {
    additionalTasks = [];
    _initialLoadingUpdate(true);
    try {
      additionalTasks = await GetAdditionalTaskService().get();
    } catch (_) {
      _initialLoadingUpdate(false);
    }
    _initialLoadingUpdate(false);
  }

  Future<bool> insertAdditionalTask(PmInsertAdditionalTaskModel model) async {
    _isLoadingUpdate(true);
    ApiInsertAdditionalTaskModel res =
        await InsertAdditionalTaskService().insert(model);
    _isLoadingUpdate(false);
    if (res.content != null) {
      Fluttertoast.showToast(
          msg: res.comment ?? "Additional Task Added Successfully",
          toastLength: Toast.LENGTH_LONG);
      return true;
    } else {
      Fluttertoast.showToast(
          msg: res.comment ?? "Failed to add additonal task",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
      return false;
    }
  }

  AdditionalTaskTypeModel getAdditionalTaskTypeFromId(String id) {
    AdditionalTaskTypeModel type = AdditionalTaskTypeModel();
    int index = additionalTasks.indexWhere((element) => element.id == id);
    if (index > -1) {
      type = additionalTasks[index];
    }
    return type;
  }

  Future<bool> updateAdditionalTask(PmUpdateAdditionalTaskModel model) async {
    _isLoadingUpdate(true);
    ApiInsertAdditionalTaskModel res =
        await UpdateAdditionalTaskService().update(model);
    _isLoadingUpdate(false);
    if (res.content != null) {
      Fluttertoast.showToast(
          msg: res.comment ?? "Additional Task edited Successfully",
          toastLength: Toast.LENGTH_LONG);
      return true;
    } else {
      Fluttertoast.showToast(
          msg: res.comment ?? "Failed to edit additonal task",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
      return false;
    }
  }

  updateNoOfPapersInUI(bool isNeeded) {
    isNoOfPapersNeeded = isNeeded;
    notifyListeners();
  }

  updateisEditDataFetched(bool isEdit) {
    isEditDataFetched = isEdit;
    notifyListeners();
  }
}
