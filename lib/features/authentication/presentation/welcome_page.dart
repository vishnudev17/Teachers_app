import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/logo.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/vertical_space.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/colors.dart';
import 'package:goethe_teachers_mobile_app/utils/strings.dart';

class WelcomaePage extends StatelessWidget {
  const WelcomaePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 450),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Logo(),
              const LargeVerticalSpace(),
              Text(
                AppStrings.welcome,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              const MediumVerticalSpace(),
              Text(
                AppStrings.welcomeMessage,
                style: TextStyle(
                  color: textGreyColor,
                ),
                textAlign: TextAlign.center,
              ),
              const LargeVerticalSpace(),
              ElevatedButton(
                  onPressed: () {
                    GoRouter.of(context).goNamed(AppRoute.login.name);
                  },
                  child: Text(
                    AppStrings.getstarted,
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
