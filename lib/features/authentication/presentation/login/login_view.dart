import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/logo.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/vertical_space.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/login.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/login/login_controller.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/colors.dart';
import 'package:goethe_teachers_mobile_app/utils/strings.dart';
import 'package:goethe_teachers_mobile_app/utils/themes.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class LoginView extends StatelessWidget {
  LoginView({super.key});

  final _formKey = GlobalKey<FormState>();
  late String email, password;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginController>(
        create: (context) => LoginController(),
        child: Consumer<LoginController>(
            builder: (context, value, child) => Scaffold(
                  body: Center(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      constraints: const BoxConstraints(maxWidth: 450),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Spacer(),
                          Logo(),
                          const Spacer(),
                          Form(
                            key: _formKey,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  AppStrings.loginHere,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                                const LargeVerticalSpace(),
                                EmailTextFormField((value) {
                                  email = value!;
                                }),
                                const MediumVerticalSpace(),
                                PasswordTextFormField((value) {
                                  password = value!;
                                }),
                                const LargeVerticalSpace(),
                                value.isLoading
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : ElevatedButton(
                                        onPressed: () async {
                                          if (_formKey.currentState!
                                              .validate()) {
                                            _formKey.currentState!.save();
                                            await value.login(Login(
                                                userName: email,
                                                password: password));
                                            if (value.isLoggedin) {
                                              context
                                                  .goNamed(AppRoute.home.name);
                                            }
                                          }
                                        },
                                        child: Text(AppStrings.login,
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white))),
                                const SmallVerticalSpace(),
                                ForgotPasswordButton()
                              ],
                            ),
                          ),
                          const Spacer()
                        ],
                      ),
                    ),
                  ),
                )));
  }
}

// ignore: must_be_immutable
class EmailTextFormField extends StatelessWidget {
  Function(String? value) onSaved;

  EmailTextFormField(this.onSaved);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.emailorPhone,
            style: Theme.of(context)
                .textTheme
                .bodySmall!
                .copyWith(color: textGreyColor)),
        const ExtraSmallVerticalSpace(),
        TextFormField(
          decoration: textFormFieldDecoration,
          inputFormatters: [
            FilteringTextInputFormatter.deny(new RegExp(r"\s\b|\b\s"))
          ],
          validator: (value) {
            if (value!.isEmpty) {
              return AppStrings.emailEmptyMessage;
            }
            return null;
          },
          onSaved: (newValue) => onSaved(newValue),
        ),
      ],
    );
  }
}

class ForgotPasswordButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextButton(
        style: TextButton.styleFrom(backgroundColor: Colors.white),
        onPressed: () => context.pushNamed(AppRoute.forgotpassword.name),
        child: Text(
          AppStrings.forgotpassword,
          style: Theme.of(context)
              .textTheme
              .labelLarge!
              .copyWith(color: textGreyColor),
        ));
  }
}

// ignore: must_be_immutable
class PasswordTextFormField extends StatelessWidget {
  Function(String? value) onSaved;

  PasswordTextFormField(this.onSaved);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.enterpassword,
          style: Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(color: textGreyColor),
        ),
        const ExtraSmallVerticalSpace(),
        TextFormField(
          inputFormatters: [
            FilteringTextInputFormatter.deny(RegExp(r"\s\b|\b\s"))
          ],
          obscureText: true,
          decoration: textFormFieldDecoration,
          validator: (value) {
            if (value!.isEmpty) {
              return AppStrings.passwordEmptyMessage;
            }
            return null;
          },
          onSaved: (newValue) => onSaved(newValue),
        ),
      ],
    );
  }
}
