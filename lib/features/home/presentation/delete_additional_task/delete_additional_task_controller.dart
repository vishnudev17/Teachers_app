import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/home/data/additional_task/delete_additional_task_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/api_models/api_delete_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_delete_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/home_controller.dart';

class DeleteAdditionalTaskController extends ChangeNotifier {
  bool isLoading = false;

  _isButtonLoadingUpdate(bool status) {
    isLoading = status;
    notifyListeners();
  }

  Future<bool> deleteAdditionalTask(
      PmDeleteAdditionalTaskModel model, HomeController homeController) async {
    _isButtonLoadingUpdate(true);
    ApiDeleteAdditionalTaskModel res =
        await DeleteAdditionalTaskService().delete(model);
    homeController.refreshHomeData();
    _isButtonLoadingUpdate(false);
    homeController.currentTaskId = "";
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
}
