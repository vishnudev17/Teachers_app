import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_delete_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/delete_additional_task/delete_additional_task_controller.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/home_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class DeleteConfirmationDialog extends StatelessWidget {
  DeleteConfirmationDialog(
      {Key? key,
      this.title = "Confirm",
      this.message = "Do you confirm this action?",
      this.cancelText = "No",
      this.confirmText = "Yes",
      /* this.confirmAction, */
      required this.homeController,
      required this.additionalTask,
      this.confirmTextColor})
      : super(key: key);

  final String title;
  final String message;
  final String cancelText;
  final String confirmText;
  final Color? confirmTextColor;
  final AdditionalTaskModel additionalTask;
  final HomeController homeController;
  /* final Function()? confirmAction; */

  double width = 0;

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    if (Platform.isIOS) {
      return ChangeNotifierProvider<DeleteAdditionalTaskController>(
          create: (context) => DeleteAdditionalTaskController(),
          child: Consumer<DeleteAdditionalTaskController>(
              builder: (context, value, child) {
            return _cupertinoDialog(context, homeController, value);
          }));
    } else {
      return ChangeNotifierProvider<DeleteAdditionalTaskController>(
          create: (context) => DeleteAdditionalTaskController(),
          child: Consumer<DeleteAdditionalTaskController>(
              builder: (context, value, child) {
            return _simpleDialog(context, homeController, value);
          }));
    }
  }

  Widget _cupertinoDialog(BuildContext context, HomeController controller,
      DeleteAdditionalTaskController loadingController) {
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
              // color: Colors.red,
              fontSize: 12),
          onPressed: () {
            context.pop();
          },
          child: Text(cancelText),
        ),
        loadingController.isLoading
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
                    color: Colors.red,
                    fontSize: 12),
                onPressed: /* confirmAction ?? */
                    () async {
                  controller.currentTaskId = additionalTask.id!;
                  bool success = await _deleteAdditionalTask(
                      additionalTask, controller, loadingController);
                  if (success) {
                    context.pop();
                  }
                },
                child: Text(confirmText),
              ),
      ],
    );
  }

  Widget _simpleDialog(BuildContext context, HomeController controller,
      DeleteAdditionalTaskController loadingController) {
    return SimpleDialog(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15))),
        title: _title(),
        titlePadding: const EdgeInsets.only(top: 29, left: 28, right: 28),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
        children: [items(context, controller, loadingController)]);
  }

  Widget items(BuildContext context, HomeController controller,
      DeleteAdditionalTaskController loadingController) {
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
              loadingController.isLoading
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
                            controller.currentTaskId = additionalTask.id!;
                            bool success = await _deleteAdditionalTask(
                                additionalTask, controller, loadingController);
                            if (success) {
                              context.pop();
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

  Future<bool> _deleteAdditionalTask(
      AdditionalTaskModel task,
      HomeController controller,
      DeleteAdditionalTaskController loadingController) async {
    PmDeleteAdditionalTaskModel model =
        PmDeleteAdditionalTaskModel(id: task.id);
    return await loadingController.deleteAdditionalTask(model, controller);
  }
}
