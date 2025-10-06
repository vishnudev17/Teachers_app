import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../data/login_service.dart';
import '../../model/login.dart';

class LoginController extends ChangeNotifier {
  bool isLoggedin = false;
  bool isLoading = false;

  final _loginService = LoginService();

  Future<void> login(Login login) async {
    isLoading = true;
    notifyListeners();

    final response = await _loginService.login(login);

    if (response.isRight) {
      isLoggedin = true;
    } else {
      Fluttertoast.showToast(
          msg: response.left.error,
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
    }
    isLoading = false;
    notifyListeners();
  }
}
