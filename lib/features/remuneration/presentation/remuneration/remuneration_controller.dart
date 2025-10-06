import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/data/download/remuneration_download_repo.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/data/remuneration_bill/get_remuneration_bills_service.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/model/api_models/api_get_remuneration_bills_model.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/model/models/remuneration_bills_model.dart';

class RemunerationController extends ChangeNotifier {
  bool isFileDowloading = false;
  int currentPaySlipid = -1;
  bool isInitialLoading = false;
  bool isLoading = false;
  List<RemunerationBillsModel> allRemuneration = <RemunerationBillsModel>[];
  List<RemunerationBillsModel> currentRemuneration = <RemunerationBillsModel>[];
  RemunerationDownloadRepo _downloadRepo = RemunerationDownloadRepo();

  int page = 0;
  int itemCount = 10;

  RemunerationController() {
    setData();
  }

  setData() async {
    initialLoadingUpdate(true);
    try {
      ApiGetRemunerationBillsModel response =
          await GetRemunerationBillsService().get();
      allRemuneration = response.content!;
      currentRemuneration = [];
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

  isFileDownloadingUpdate(bool status) {
    isFileDowloading = status;
    notifyListeners();
  }

  downloadPaySlip(RemunerationBillsModel remuneration) async {
    // if (remuneration.downloadLink != null) {
    //   if (remuneration.downloadLink!.isNotEmpty) {
    isFileDownloadingUpdate(true);
    await _downloadRepo.downloadRemunerationPDF(remuneration.billId!);
    isFileDownloadingUpdate(false);
    currentPaySlipid = -1;
    //   } else {
    //     currentPaySlipid = -1;
    //     Fluttertoast.showToast(
    //         msg: "Failed to Download",
    //         backgroundColor: Colors.red,
    //         toastLength: Toast.LENGTH_LONG);
    //   }
    // }
  }

  loadMoreData() async {
    isLoading = true;
    if (allRemuneration.length > currentRemuneration.length) {
      List<RemunerationBillsModel> remunerationDt =
          allRemuneration.skip(page * itemCount).take(itemCount).toList();
      if (remunerationDt.isNotEmpty) {
        currentRemuneration.addAll(remunerationDt);
        page++;
      } else {
        // _paginateApiCall();
      }
    }

    isLoading = false;
    notifyListeners();
  }
}
