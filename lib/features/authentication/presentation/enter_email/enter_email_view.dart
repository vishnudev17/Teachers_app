import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/vertical_space.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/sendotp.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/forgot_password/forgot_password_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/colors.dart';
import 'package:goethe_teachers_mobile_app/utils/string_validator.dart';
import 'package:provider/provider.dart';

import '../../../../utils/strings.dart';
import '../../../../utils/themes.dart';

class EnterEmailView extends StatefulWidget {
  @override
  State<EnterEmailView> createState() => _EnterEmailViewState();
}

class _EnterEmailViewState extends State<EnterEmailView> {
  late String email;

  final _formKey = GlobalKey<FormState>();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            AppStrings.enteremailID,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(fontWeight: FontWeight.bold),
          ),
          const LargeVerticalSpace(),
          EmailForResetPassword((value) {
            email = value!;
          }),
          const MediumVerticalSpace(),
          isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : ElevatedButton(
                  onPressed: () async {
                    setState(() {
                      isLoading = true;
                    });
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      await Provider.of<ForgotPasswordController>(context,
                              listen: false)
                          .getOtp(SendOTP(emailId: email));
                    }
                    setState(() {
                      isLoading = false;
                    });
                  },
                  child: const Text(AppStrings.submit))
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class EmailForResetPassword extends StatelessWidget {
  EmailForResetPassword(this.onSaved, {super.key});
  Function(String? value) onSaved;
  RegexValidator emailValidator = EmailValidator();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.emailforresetpassword,
          style: TextStyle(color: textGreyColor),
        ),
        const ExtraSmallVerticalSpace(),
        TextFormField(
          inputFormatters: [
            FilteringTextInputFormatter.deny(RegExp(r"\s\b|\b\s"))
          ],
          onSaved: (value) => onSaved(value),
          decoration: textFormFieldDecoration,
          validator: (value) {
            if (value!.isEmpty) {
              return AppStrings.emailEmptyMessage;
            } else if (!emailValidator.isValid(value)) {
              return AppStrings.entervalidemail;
            } else {
              return null;
            }
          },
        )
      ],
    );
  }
}
