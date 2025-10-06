import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/sendotp.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/reset_password.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/verify_otp.dart';

import '../../data/forgot_password_repo.dart';

enum ForgotPasswordStage { email, otp, newpassword }

class ForgotPasswordController extends ChangeNotifier {
  ForgotPasswordStage stage = ForgotPasswordStage.email;
  final ForgotPasswordRepo _repo = ForgotPasswordRepo();
  late String _otp, _userid;
  bool complete = false;

  _updateStage(ForgotPasswordStage stage) {
    this.stage = stage;
    notifyListeners();
  }

  Future<void> getOtp(SendOTP model) async {
    final result = await _repo.sendOtp(model);

    if (result.isRight) {
      SendOTP otpResponse = result.right;
      _userid = otpResponse.userId!;
      _updateStage(ForgotPasswordStage.otp);
    } else {
      Fluttertoast.showToast(
          msg: result.left.error,
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
    }
  }

  Future<void> verifyOTP(String otp) async {
    _otp = otp;
    VerifyOTP verifyOTP = VerifyOTP(userID: _userid, otp: otp);
    final result = await _repo.verifyOTP(verifyOTP);
    if (result.isRight) {
      _updateStage(ForgotPasswordStage.newpassword);
    } else {
      Fluttertoast.showToast(
          msg: result.left.error,
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
    }
  }

  Future<void> resetpassword(String newpassword) async {
    final result = await _repo.resetPassword(
        ResetPassword(newPassword: newpassword, otp: _otp, userId: _userid));
    if (result.isRight) {
      complete = true;
      notifyListeners();
    } else {
      Fluttertoast.showToast(
          msg: result.left.error,
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
    }
  }
}
