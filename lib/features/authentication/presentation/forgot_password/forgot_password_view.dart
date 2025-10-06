import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/logo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/enter_email/enter_email_view.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/enter_otp/otp_view.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/enter_password/new_password_view.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/forgot_password/forgot_password_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/constants.dart';
import 'package:provider/provider.dart';

class ForgotPasswordView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ForgotPasswordController>(
        create: (_) => ForgotPasswordController(),
        child: Consumer<ForgotPasswordController>(
            builder: (context, value, child) {
          return Scaffold(
            body: Center(
              child: Container(
                padding: EdgeInsets.all(20),
                constraints: BoxConstraints(maxWidth: maxWidthForForm),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Logo(),
                    const Spacer(),
                    mapStages(value.stage),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          );
        }));
  }

  Widget mapStages(ForgotPasswordStage stage) {
    switch (stage) {
      case ForgotPasswordStage.email:
        return EnterEmailView();
      case ForgotPasswordStage.newpassword:
        return NewPasswordView();
      case ForgotPasswordStage.otp:
        return OTPView();

      default:
        return EnterEmailView();
    }
  }
}
