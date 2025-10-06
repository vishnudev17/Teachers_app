import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_user_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/user.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/allowance/get_all_allowance_types_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/allowance/insert_allowance_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_insert_allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_types_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_create_allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/allowance/allowance_controller.dart';

class AddNewAllowanceController extends ChangeNotifier {
  AuthLocalUserRepo authLocalUserRepo = AuthLocalUserRepo();
  List<AllowanceTypesModel> allowanceSettings = <AllowanceTypesModel>[];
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

  AddNewAllowanceController() {
    setData();
  }

  setData() async {
    user = await authLocalUserRepo.getUser();
    _getAllowanceTypeData();
  }

  _getAllowanceTypeData() async {
    allowanceSettings = [];
    _initialLoadingUpdate(true);
    try {
      allowanceSettings = await GetAllowanceTypesService().get();
    } catch (_) {
      _initialLoadingUpdate(false);
    }
    _initialLoadingUpdate(false);
  }

  Future<bool> insertAllowance(PmCreateAllowanceModel model,
      AllowanceController allowanceController) async {
    _isLoadingUpdate(true);
    ApiInsertAllowanceModel res = await InsertAllowanceService().insert(model);
    _isLoadingUpdate(false);
    if (res.comment == "Created successfully." || res.statusCode == 200) {
      Fluttertoast.showToast(
          msg: res.comment ?? "Allowance Added Successfully",
          toastLength: Toast.LENGTH_LONG);
      return true;
    } else {
      Fluttertoast.showToast(
          msg: res.comment ?? "Failed to add Allowance",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
      return false;
    }
  }

  AllowanceTypesModel getAllowanceTypeFromId(int id) {
    AllowanceTypesModel type = AllowanceTypesModel();
    int index = allowanceSettings.indexWhere((element) => element.value == id);
    if (index > -1) {
      type = allowanceSettings[index];
    }
    return type;
  }
}
