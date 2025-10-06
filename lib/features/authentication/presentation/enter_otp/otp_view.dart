import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:goethe_teachers_mobile_app/common_widgets/vertical_space.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/forgot_password/forgot_password_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/colors.dart';
import 'package:goethe_teachers_mobile_app/utils/strings.dart';
import 'package:goethe_teachers_mobile_app/utils/themes.dart';
import 'package:provider/provider.dart';

class OTPView extends StatefulWidget {
  OTPView({super.key});

  @override
  State<OTPView> createState() => _OTPViewState();
}

class _OTPViewState extends State<OTPView> {
  final _formKey = GlobalKey<FormState>();

  late List<String> otp = List<String>.filled(6, '-1');
  bool isOtpValid = true;
  bool isLoading = false;

  bool checkOTPValid() {
    print(otp);
    if (otp.contains('-1') || otp.contains('')) {
      setState(() {
        isOtpValid = false;
      });
      return false;
    }
    setState(() {
      isOtpValid = true;
    });
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          AppStrings.enterotp,
          style: Theme.of(context)
              .textTheme
              .headlineSmall!
              .copyWith(fontWeight: FontWeight.bold),
        ),
        const LargeVerticalSpace(),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.otpMessage,
              style: TextStyle(color: textGreyColor),
            ),
          ],
        ),
        const SmallVerticalSpace(),
        Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.disabled,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OTPTextField((value) => otp[0] = value!),
              OTPTextField((value) => otp[1] = value!),
              OTPTextField((value) => otp[2] = value!),
              OTPTextField((value) => otp[3] = value!),
              OTPTextField((value) => otp[4] = value!),
              OTPTextField((value) => otp[5] = value!),
            ],
          ),
        ),
        // SmallVerticalSpace(),
        // if (!isOtpValid)
        //   Text(
        //     entervalidotpMessage,
        //     style: TextStyle(color: Colors.red),
        //   ),
        const LargeVerticalSpace(),
        isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : ElevatedButton(
                onPressed: () async {
                  _formKey.currentState!.save();
                  if (checkOTPValid()) {
                    setState(() {
                      isLoading = true;
                    });
                    await Provider.of<ForgotPasswordController>(context,
                            listen: false)
                        .verifyOTP(otp.join(',').replaceAll(',', ''));
                    setState(() {
                      isLoading = false;
                    });
                  }
                },
                child: Text(
                  AppStrings.submit,
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ))
      ],
    );
  }
}

// ignore: must_be_immutable
class OTPTextField extends StatelessWidget {
  OTPTextField(this.onSaved, {super.key});

  Function(String? value) onSaved;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: TextFormField(
          onChanged: (value) {
            if (value.length == 1) {
              FocusScope.of(context).nextFocus();
            }
          },
          onSaved: (value) {
            onSaved(value);
          },
          decoration: textFormFieldDecoration.copyWith(
            errorStyle: const TextStyle(height: 0, fontSize: 0),
          ),
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          inputFormatters: [
            LengthLimitingTextInputFormatter(1),
            FilteringTextInputFormatter.digitsOnly
          ],
        ),
      ),
    );
  }
}
