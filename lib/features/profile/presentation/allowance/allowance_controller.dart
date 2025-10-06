import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/allowance/get_all_allowance_types_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/allowance/get_allowance_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_types_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_get_allowance_model.dart';

class AllowanceController extends ChangeNotifier {
  bool isInitialLoading = false;
  bool isLoading = false;
  List<AllowanceTypesModel> allowanceSettings = <AllowanceTypesModel>[];
  List<AllowanceModel> allAllowance = <AllowanceModel>[];
  List<AllowanceModel> currentAllowence = <AllowanceModel>[];
  PmGetAllowanceModel getAllowanceModel =
      PmGetAllowanceModel(count: 0, index: 0);

  int page = 0;
  int itemCount = 10;

  AllowanceController() {
    setData();
  }

  setData() async {
    initialLoadingUpdate(true);
    try {
      allowanceSettings = [];
      allowanceSettings = await GetAllowanceTypesService().get();
      /* getAllowanceModel = PmGetAllowanceModel(index: 1, count: 20);
      allAllowance = await GetAllowanceService().get(getAllowanceModel);
      currentAllowence = []; */
    } catch (_) {
      initialLoadingUpdate(false);
    }
    await loadMoreData();
    initialLoadingUpdate(false);
  }

  initialLoadingUpdate(bool status) {
    isInitialLoading = status;
    notifyListeners();
  }

  isLoadingUpdate(bool status) {
    if (!isInitialLoading) {
      isLoading = status;
    }
    notifyListeners();
  }

  loadMoreData() async {
    isLoadingUpdate(true);
    if (allAllowance.length > currentAllowence.length) {
      List<AllowanceModel> allowanceDt =
          allAllowance.skip(page * itemCount).take(itemCount).toList();
      if (allowanceDt.isNotEmpty) {
        currentAllowence.addAll(allowanceDt);
        page++;
      } else {}
    } else {
      await _paginateApiCall();
    }

    isLoadingUpdate(false);
  }

  _paginateApiCall() async {
    page++;
    PmGetAllowanceModel params =
        PmGetAllowanceModel(index: page, count: itemCount);
    List<AllowanceModel> newAllowance = await GetAllowanceService().get(params);
    allAllowance = allAllowance + newAllowance;
    if (allAllowance.isNotEmpty) {
      page--;
      if (allAllowance.length > currentAllowence.length) {
        List<AllowanceModel> allowanceDt =
            allAllowance.skip(page * itemCount).take(itemCount).toList();
        if (allowanceDt.isNotEmpty) {
          currentAllowence.addAll(allowanceDt);
          page++;
        }
      }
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

  resetData() {
    allAllowance = <AllowanceModel>[];
    currentAllowence = <AllowanceModel>[];
    page = 0;
    itemCount = 10;
  }

  refreshAllowanceData() async {
    resetData();
    await setData();
  }
}
