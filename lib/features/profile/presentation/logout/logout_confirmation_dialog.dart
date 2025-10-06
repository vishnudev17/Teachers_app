import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/logout/logout_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../routing/app_router.dart';

// ignore: must_be_immutable
class LogoutConfirmationDialog extends StatelessWidget {
  LogoutConfirmationDialog(
      {Key? key,
      this.title = "Confirm",
      this.message = "Do you confirm this action?",
      this.cancelText = "No",
      this.confirmText = "Yes",
      /* this.confirmAction, */
      this.confirmTextColor})
      : super(key: key);

  final String title;
  final String message;
  final String cancelText;
  final String confirmText;
  final Color? confirmTextColor;
  /* final Function()? confirmAction; */

  double width = 0;

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    if (Platform.isIOS) {
      return ChangeNotifierProvider<LogoutController>(
          create: (context) => LogoutController(),
          child: Consumer<LogoutController>(builder: (context, value, child) {
            return _cupertinoDialog(context, value);
          }));
    } else {
      return ChangeNotifierProvider<LogoutController>(
          create: (context) => LogoutController(),
          child: Consumer<LogoutController>(builder: (context, value, child) {
            return _simpleDialog(context, value);
          }));
    }
  }

  Widget _cupertinoDialog(BuildContext context, LogoutController controller) {
    return CupertinoAlertDialog(
      title: Text(title,
          style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w600,
              color: AppColors.titleBlack,
              fontSize: 15)),
      content: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(message,
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w500,
                color: AppColors.titleBlack,
                fontSize: 12)),
      ),
      actions: [
        CupertinoDialogAction(
          textStyle: GoogleFonts.montserrat(
              fontWeight: FontWeight.w500,
              color: AppColors.titleBlack,
              fontSize: 12),
          onPressed: () {
            context.pop();
          },
          child: Text(cancelText),
        ),
        controller.isLoading
            ? Container(
                padding: const EdgeInsets.only(top: 7),
                width: 75,
                alignment: Alignment.center,
                child: const SizedBox(
                  height: 30,
                  width: 30,
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                    ),
                  ),
                ),
              )
            : CupertinoDialogAction(
                textStyle: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w500,
                    color: confirmTextColor,
                    fontSize: 12),
                onPressed: /* confirmAction ?? */
                    () async {
                  bool success = await controller.logout();
                  if (success) {
                    context.pushReplacementNamed(AppRoute.welcomepage.name);
                  }
                },
                child: Text(confirmText),
              ),
      ],
    );
  }

  Widget _simpleDialog(BuildContext context, LogoutController controller) {
    return SimpleDialog(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15))),
        title: _title(),
        titlePadding: const EdgeInsets.only(top: 29, left: 28, right: 28),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
        children: [items(context, controller)]);
  }

  Widget items(BuildContext context, LogoutController controller) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(message,
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  color: AppColors.titleBlack,
                  fontSize: 12)),
          verticalSpace(22),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,
            children: [
              InkWell(
                  splashColor: AppColors.primaryColor.withOpacity(.3),
                  highlightColor: AppColors.primaryColor.withOpacity(.2),
                  borderRadius: BorderRadius.circular(5),
                  onTap: () {
                    // false
                    context.pop();
                  },
                  child: Container(
                      height: 43,
                      width: 75,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10)),
                      child: Text(
                        cancelText,
                        style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            color: Colors.red,
                            fontSize: 12),
                      ))),
              horizontalSpace(6),
              controller.isLoading
                  ? Container(
                      width: 75,
                      alignment: Alignment.center,
                      child: const SizedBox(
                        height: 30,
                        width: 30,
                        child: Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                          ),
                        ),
                      ),
                    )
                  : SizedBox(
                      height: 43,
                      width: 75,
                      child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          onPressed: /* confirmAction ?? */
                              () async {
                            bool success = await controller.logout();
                            if (success) {
                              context.pushReplacementNamed(
                                  AppRoute.welcomepage.name);
                            }
                          },
                          child: Text(
                            confirmText,
                            style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                                fontSize: 12),
                          ))),
            ],
          )
        ],
      ),
    );
  }

  Widget _title() {
    return Text(title,
        style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w600,
            color: AppColors.titleBlack,
            fontSize: 15));
  }
}
