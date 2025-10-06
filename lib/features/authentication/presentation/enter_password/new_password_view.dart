import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/forgot_password/forgot_password_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/colors.dart';
import 'package:goethe_teachers_mobile_app/utils/string_validator.dart';
import 'package:goethe_teachers_mobile_app/utils/strings.dart';
import 'package:goethe_teachers_mobile_app/utils/themes.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/vertical_space.dart';
import '../../../../routing/app_router.dart';

ValueNotifier<String> firstPassword = ValueNotifier('');

class NewPasswordView extends StatefulWidget {
  @override
  State<NewPasswordView> createState() => _NewPasswordViewState();
}

class _NewPasswordViewState extends State<NewPasswordView> {
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          Text(
            AppStrings.enterpassword,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(fontWeight: FontWeight.bold),
          ),
          const LargeVerticalSpace(),
          Row(
            children: [
              Text(
                AppStrings.enternewpassword,
                style: TextStyle(color: textGreyColor),
              ),
            ],
          ),
          const SmallVerticalSpace(),
          FirstPaswordField(),
          const SmallVerticalSpace(),
          Row(
            children: [
              Text(
                AppStrings.reenternewpassword,
                style: TextStyle(color: textGreyColor),
              ),
            ],
          ),
          const SmallVerticalSpace(),
          SecondPaswordField(),
          const LargeVerticalSpace(),
          isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        isLoading = true;
                      });
                      await Provider.of<ForgotPasswordController>(context,
                              listen: false)
                          .resetpassword(firstPassword.value);
                      bool isComplete = Provider.of<ForgotPasswordController>(
                              context,
                              listen: false)
                          .complete;
                      if (isComplete) {
                        showPasswordResetConfirmation(context);
                      }

                      setState(() {
                        isLoading = false;
                      });
                    }
                  },
                  child: Text(
                    AppStrings.submit,
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ))
        ],
      ),
    );
  }

  showPasswordResetConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.passwordResetSuccess),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: const Text(AppStrings.pleaseloginwithnewpassword),
        actions: [
          TextButton(
              onPressed: () => context.goNamed(AppRoute.login.name),
              child: const Text('Okay'))
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class FirstPaswordField extends StatelessWidget {
  FirstPaswordField({super.key});

  RegexValidator passwordValidator = PasswordValidator();
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: (value) {
        firstPassword.value = value;
      },
      decoration: textFormFieldDecoration.copyWith(errorMaxLines: 3),
      obscureText: true,
      validator: (value) {
        if (value!.isEmpty) {
          return AppStrings.passwordEmptyMessage;
        } else if (!passwordValidator.isValid(value)) {
          return AppStrings.passwordContentsMessage;
        } else {
          return null;
        }
      },
    );
  }
}

class SecondPaswordField extends StatelessWidget {
  SecondPaswordField({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: firstPassword,
        builder: (context, String firstPass, Widget? child) {
          return TextFormField(
            decoration: textFormFieldDecoration.copyWith(errorMaxLines: 2),
            obscureText: true,
            validator: (value) {
              if (value!.isEmpty) {
                return AppStrings.passwordEmptyMessage;
              } else if (value.compareTo(firstPass) != 0) {
                return AppStrings.passwordnotmatch;
              } else {
                return null;
              }
            },
          );
        });
  }
}
