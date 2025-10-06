import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/core/network_service.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/reset_password.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/verify_otp.dart';

import '../model/sendotp.dart';

class ForgotPasswordRepo {
  final NetworkService _networkService = NetworkService();
  final String getOtpPath = '/AuthServiceMobile/GetPasswordResetOTP';
  final String passwordResetPath = '/AuthServiceMobile/ResetPasswordByOTP';
  final String verifyOTPPath = '/AuthServiceMobile/VerifyOTP';

  Future<Either<Error, SendOTP>> sendOtp(SendOTP model) async {
    Either<Error, Response> result = await _networkService.postRequest(
        path: getOtpPath, body: model.toJson());
    if (result.isRight) {
      return Right(SendOTP.fromjson(result.right.body));
    } else {
      return Left(result.left);
    }
  }

  Future<Either<Error, bool>> verifyOTP(VerifyOTP verifyOTP) async {
    final result = await _networkService.postRequest(
        path: verifyOTPPath, body: verifyOTP.toJson());
    print(result.right.body);
    if (result.isRight) {
      return Right(true);
    } else {
      return Left(result.left);
    }
  }

  Future<Either<Error, bool>> resetPassword(ResetPassword model) async {
    final result = await _networkService.postRequest(
        path: passwordResetPath, body: model.toJson());
    if (result.isRight) {
      return const Right(true);
    } else {
      return Left(result.left);
    }
  }
}
