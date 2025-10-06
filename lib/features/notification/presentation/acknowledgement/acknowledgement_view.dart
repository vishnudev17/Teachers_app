import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/custom_back_button.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/models/notification.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/params_models/pm_confirmation_from_faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/notification/presentation/acknowledgement/acknowledgement_controller.dart';
import 'package:goethe_teachers_mobile_app/features/notification/presentation/notification/notification_controller.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/profile_page/profile_controller.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/app_utility.dart';
import 'package:goethe_teachers_mobile_app/utils/custom_sliver_delegate.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AcknowledgementView extends StatefulWidget {
  final NotificationModel notification;
  final NotificationController notificationController;
  const AcknowledgementView(
      {super.key,
      required this.notification,
      required this.notificationController});

  @override
  State<AcknowledgementView> createState() => _AcknowledgementViewState();
}

class _AcknowledgementViewState extends State<AcknowledgementView> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AcknowledgementController>(
      create: (context) => AcknowledgementController(),
      child:
          Consumer<AcknowledgementController>(builder: (context, value, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!value.dataFetched) {
            if (!value.initialLoading) {
              value.setData(widget.notification.referenceId!);
            }
          }
        });
        return Scaffold(
          backgroundColor: AppColors.white,
          body: SafeArea(
              child: Container(
            child: ScrollConfiguration(
              behavior: NoGlowScrollBehaviour(),
              child: CustomScrollView(slivers: [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: SliverAppBarDelegate(
                      minHeight: 90, maxHeight: 90, child: _titleCard()),
                ),
                SliverList(
                    delegate:
                        SliverChildListDelegate([_acknowledgePage(value)]))
              ]),
            ),
          )),
        );
      }),
    );
  }

  Widget _titleCard() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              const CustomBackButton(),
              horizontalSpace(20),
              Text(
                "Assignment",
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.titleBlack,
                    fontSize: 18),
              ),
            ],
          ),
          Consumer<ProfileController>(builder: (context, value, child) {
            return Container(
              height: 58,
              width: 58,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: InkWell(
                onTap: () {
                  context.goNamed(AppRoute.profile.name);
                },
                child: value.faculty.profileImageUrl != null
                    ? Image.network(value.faculty.profileImageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, url, error) => _placeHolder())
                    : _placeHolder(),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _placeHolder() {
    return Image.asset(
      Utils.getAssetPng("img_profile"),
      fit: BoxFit.cover,
    );
  }

  Widget _acknowledgePage(AcknowledgementController controller) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30, bottom: 30, top: 15),
      child: controller.initialLoading
          ? const Padding(
              padding: EdgeInsets.only(top: 120),
              child: Center(child: CircularProgressIndicator()),
            )
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              decoration: BoxDecoration(
                color: AppColors.profileGrey,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _acknowledgeText(),
                  _timetableListView(controller),
                  _footerButton(controller)
                ],
              ),
            ),
    );
  }

  Widget _acknowledgeText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Consumer<ProfileController>(builder: (context, value, child) {
          return Text(
            "Hi ${value.faculty.firstName} ${value.faculty.lastName},",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.titleBlack,
                fontSize: 12),
          );
        }),
        verticalSpace(22),
        Text(
          "You have been assigned as the faculty in charge of the following batch. Please go through the timetable and confirm at the earliest.",
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              letterSpacing: 0.5,
              fontWeight: FontWeight.w500,
              color: AppColors.titleBlack,
              fontSize: 12),
        ),
      ],
    );
  }

  Widget _timetableListView(AcknowledgementController controller) {
    if (controller.batchTimeTables.isEmpty) {
      return _emptyHolder();
    } else {
      return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          primary: true,
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.only(top: 10, bottom: 4),
          itemCount: controller.batchTimeTables.length,
          itemBuilder: (context, index) {
            return _timetableTile(index, controller.batchTimeTables[index]);
          });
    }
  }

  Widget _emptyHolder() {
    return Padding(
      padding: const EdgeInsets.only(top: 95, bottom: 95),
      child: Center(
        child: SizedBox(
          height: 249,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SvgPicture.asset(
                Utils.getAssetSvg("img_task_empty"),
                fit: BoxFit.contain,
              ),
              Text(
                "No Tasks yet",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.emptyGrey,
                    fontSize: 16),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _timetableTile(int index, TimeTableModel timeTable) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
          color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      Utils.getAssetPng('ic_date'),
                      height: 12,
                    ),
                    horizontalSpace(4),
                    Text(
                      "${getDateStringToFormattedDateTime(timeTable.startDate!)} To ${getDateStringToFormattedTime(timeTable.endDate!)}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppColors.titleBlack,
                          fontSize: 12),
                    ),
                  ],
                ),
              ),
              _batchLabel(timeTable)
            ],
          ),
          verticalSpace(9),
          Text(
            // "Trivandrum - Class A",
            "${timeTable.centerName} - ${timeTable.classRoomName}",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.titleBlack,
                fontSize: 15),
          ),
          verticalSpace(8),
          _tileCourseType(timeTable)
        ],
      ),
    );
  }

  Widget _tileCourseType(TimeTableModel timeTable) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: 10,
          width: 10,
          decoration: BoxDecoration(
              color: getStatusColor(timeTable.courseType!),
              shape: BoxShape.circle),
        ),
        horizontalSpace(6),
        Text(
          "Regular Course",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.lightGrey,
              fontSize: 10),
        )
      ],
    );
  }

  Widget _batchLabel(TimeTableModel timeTable) {
    return Container(
      /*  height: 27,
          width: 27, */
      padding: const EdgeInsets.all(8),
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
          color: getBatchColor(timeTable.courseLevel!), shape: BoxShape.circle),
      child: Text(
        timeTable.courseLevel!,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            fontWeight: FontWeight.w500, color: AppColors.white, fontSize: 12),
      ),
    );
  }

  Widget _footerButton(AcknowledgementController controller) {
    return controller.isLoading
        ? const Center(
            child: SizedBox(
                height: 27,
                width: 27,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                )),
          )
        : SizedBox(
            height: 27,
            width: double.infinity,
            child: TextButton(
              style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.center,
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.green,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
              onPressed: () async {
                bool success = await _acknowledgeTimeTable(controller);
                if (success) {
                  _refreshNotificationData(widget.notificationController);
                  if (context.mounted) context.pop();
                }
              },
              child: Text(
                "ACKNOWLEDGE",
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                    fontSize: 9),
              ),
            ),
          );
  }

  Future<bool> _acknowledgeTimeTable(
      AcknowledgementController controller) async {
    PmConfirmationFromFacultyModel model = PmConfirmationFromFacultyModel(
        batchId: widget.notification.referenceId,
        batchStatus: 6,
        userId: controller.user!.userId);
    return await controller.setConfirmation(model, widget.notification);
  }

  _refreshNotificationData(NotificationController notificationController) {
    notificationController.refresNotificationData();
  }

  Color getStatusColor(String status) {
    return AppUtility.getCourseTypeColor(status);
  }

  Color getBatchColor(String batchName) {
    return AppUtility.getBatchColor(batchName);
  }

  //7:00 PM
  String getDateStringToFormattedTime(String dtToFormat) {
    String formattedDate = "";
    try {
      DateTime dateValue = DateTime.parse(dtToFormat);
      formattedDate = DateFormat("jm").format(dateValue);
    } catch (_) {}

    return formattedDate;
  }

  //04/12/2023, 04:00 PM
  String getDateStringToFormattedDateTime(String dtToFormat) {
    String formattedDate = "";
    try {
      DateTime dateValue = DateTime.parse(dtToFormat);
      formattedDate = DateFormat("d/M/y, h:mm a").format(dateValue);
    } catch (_) {}

    return formattedDate;
  }
}
