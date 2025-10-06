import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/logout/logout_service.dart';

import '../../../home/model/api_models/api_session_split_model.dart';

class LogoutController extends ChangeNotifier {
  bool isLoading = false;

  _isLoadingUpdate(bool status) {
    isLoading = status;
    notifyListeners();
  }

  Future<bool> logout() async {
    _isLoadingUpdate(true);
    ApiSessionSplitModel res = await LogoutService().logout();
    _isLoadingUpdate(false);
    if (res.content != null && res.content!.isNotEmpty) {
      return true;
    } else {
      Fluttertoast.showToast(
          msg: res.comment!.isNotEmpty ? res.comment! : "Failed to Logout",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
      return false;
    }
  }
}
