import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_session_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_session_split.model.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/home_controller.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/task_reschedule/search_field.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/task_reschedule/task_reschedule_controller.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/faculty_model.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class TaskRescheduleView extends StatefulWidget {
  final HomeController homeController;
  final TimeTableModel timeTable;
  const TaskRescheduleView(
      {super.key, required this.timeTable, required this.homeController});

  @override
  State<TaskRescheduleView> createState() => _TaskRescheduleViewState();
}

class _TaskRescheduleViewState extends State<TaskRescheduleView> {
  double width = 0;
  int selectedIndex = -1;
  bool isExpanded = false;
  TaskRescheduleController? controller;
  TextEditingController searchController = TextEditingController();

  DateTime _initialowerValue = DateTime.now();
  DateTime _initialupperValue = DateTime.now().add(const Duration(days: 1));

  DateTime lowerValue = DateTime.now();
  DateTime upperValue = DateTime(2005, 01, 01);

  SfRangeValues _values = SfRangeValues(
      DateTime.now().add(const Duration(hours: 5)),
      DateTime.now().add(const Duration(hours: 12)));
  @override
  void initState() {
    // TODO: implement initState
    setInitData();

    super.initState();
  }

  setInitData() {
    _initialowerValue = DateTime.parse(widget.timeTable.startDate!);
    _initialupperValue = DateTime.parse(widget.timeTable.endDate!);
    lowerValue = _initialowerValue;
    upperValue = _initialupperValue;
    _values = SfRangeValues(lowerValue, upperValue);
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return MultiProvider(
        providers: [
          ChangeNotifierProvider<TaskRescheduleController>(
              create: (_) => TaskRescheduleController()),
        ],
        child: Consumer<TaskRescheduleController>(
            builder: (context, value, child) {
          controller = value;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!value.dataFetched) {
              controller!.getAvailableTeachersData(widget.timeTable);
            }
          });
          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            contentPadding: EdgeInsets.zero,
            content: items(value),
          );
        })
        /*  SimpleDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      contentPadding: const EdgeInsets.all(0),
      children: [items()],
    ) */
        );
  }

  Widget items(TaskRescheduleController controller) {
    return Container(
      height: 620,
      width: width,
      decoration: BoxDecoration(
          color: AppColors.white, borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              top: 18,
              left: 19,
              right: 19,
            ),
            child: SearchField(
              controller: searchController,
              autofocus: false,
              onSubmitData: (String searchText) {
                controller.searchFaculty(searchText);
              },
              onChanged: (String searchText) {
                controller.searchFaculty(searchText);
              },
              onFieldSubmitted: (String searchText) {
                controller.searchFaculty(searchText);
              },
            ),
          ),
          verticalSpace(17),
          _expandableRangeSelection(controller),
          verticalSpace(16),
          _customDivider(),
          verticalSpace(23),
          _memberList(controller),
          _footerButton(isExpanded ? true : false, controller)
        ],
      ),
    );
  }

  Widget _memberList(TaskRescheduleController controller) {
    return Expanded(
      child: controller.initialLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true,
              primary: true,
              scrollDirection: Axis.vertical,
              padding: const EdgeInsets.only(bottom: 20, top: 10),
              itemCount: controller.filteredAvailableTeachers.length,
              itemBuilder: (context, index) {
                return _employeeTile(index,
                    controller.filteredAvailableTeachers[index], controller);
              }),
    );
  }

  Widget _customDivider() {
    return const Divider(
      color: AppColors.dividerGrey,
    );
  }

  Widget _employeeTile(
      int index, FacultyModel faculty, TaskRescheduleController controller) {
    return TextButton(
      style: TextButton.styleFrom(
        alignment: Alignment.centerLeft,
        foregroundColor: AppColors.profileGrey,
        padding: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
        backgroundColor:
            selectedIndex == index ? AppColors.profileGrey : AppColors.white,
      ),
      onPressed: () {
        selectedIndex = index;
        controller.refreshState();
      },
      child: Container(
        height: 61,
        padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 11),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 40,
              width: 40,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: faculty.profileImageUrl != null
                  ? faculty.profileImageUrl != null ||
                          faculty.profileImageUrl!.isNotEmpty
                      ? Image.network(faculty.profileImageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, url, error) => _placeHolder())
                      : _placeHolder()
                  : _placeHolder(),
            ),
            horizontalSpace(17),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${faculty.firstName!} ${faculty.lastName!}",
                  maxLines: 1,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.titleBlack,
                      fontSize: 14),
                ),
                verticalSpace(6),
                Text(
                  faculty.centerName!,
                  maxLines: 1,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.lightGrey,
                      fontSize: 9),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeHolder() {
    return Image.asset(
      Utils.getAssetPng("img_profile"),
      fit: BoxFit.cover,
    );
  }

  Widget _footerButton(bool isValidate, TaskRescheduleController controller) {
    return controller.isLoading
        ? const Padding(
            padding: EdgeInsets.symmetric(vertical: 17),
            child: Center(
              child: SizedBox(
                  height: 27,
                  width: 27,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                  )),
            ),
          )
        : Container(
            alignment: Alignment.center,
            decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10))),
            padding: const EdgeInsets.symmetric(vertical: 17),
            child: SizedBox(
              width: 66,
              height: 27,
              child: TextButton(
                style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.center,
                    backgroundColor: isValidate
                        ? AppColors.primaryColor
                        : AppColors.buttonGrey,
                    foregroundColor:
                        isValidate ? AppColors.green : AppColors.buttonGrey,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                onPressed: () async {
                  if (isValidate) {
                    if (selectedIndex > -1) {
                      bool success = await _sessionSplit(controller);
                      if (success) {
                        _refreshHomeData(widget.homeController);
                        context.pop();
                      }
                    } else {
                      Fluttertoast.showToast(
                          msg: "Please select a teacher",
                          backgroundColor: Colors.red,
                          toastLength: Toast.LENGTH_LONG);
                    }
                  }
                },
                child: Text(
                  "Submit",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                      fontSize: 9),
                ),
              ),
            ),
          );
  }

  Widget _expandableRangeSelection(TaskRescheduleController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 19),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        decoration: BoxDecoration(
            color: AppColors.textFieldFill,
            borderRadius: BorderRadius.circular(10)),
        child: isExpanded
            ? _expandedView(controller)
            : InkWell(
                onTap: () {
                  isExpanded = true;
                  controller.refreshState();
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Select Time Range",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColors.filterTextGreen,
                          fontSize: 11),
                    ),
                    Image.asset(
                      Utils.getAssetPng("ic_down_arrow"),
                      fit: BoxFit.cover,
                      color: AppColors.backArrowGrey,
                      alignment: Alignment.center,
                    )
                  ],
                ),
              ),
      ),
    );
  }

  Widget _expandedView(TaskRescheduleController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select Time Range",
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.filterTextGreen,
              fontSize: 11),
        ),
        verticalSpace(15),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              DateFormat('h:mm').format(_initialowerValue),
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.lightGrey,
                  fontSize: 8),
            ),
            Text(
              DateFormat('h:mm').format(_initialupperValue),
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.lightGrey,
                  fontSize: 8),
            ),
          ],
        ),
        verticalSpace(30),
        _rangeSlider(controller)
      ],
    );
  }

  Widget _rangeSlider(TaskRescheduleController controller) {
    return SfRangeSliderTheme(
      data: SfRangeSliderThemeData(
        tooltipBackgroundColor: AppColors.white.withOpacity(0.2),
        activeTrackHeight: 3.2,
        activeTrackColor: AppColors.primaryColor,
        inactiveTrackColor: AppColors.primaryColor.withOpacity(0.6),
        inactiveTrackHeight: 3,
        overlayRadius: 0,
        tooltipTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.lightGrey,
            fontSize: 8),
      ),
      child: SfRangeSlider(
        values: _values,
        min: _initialowerValue,
        max: _initialupperValue,
        dateFormat: DateFormat('h:mm'),
        dateIntervalType: DateIntervalType.years,
        shouldAlwaysShowTooltip: true,
        startThumbIcon: Container(
          height: 13,
          width: 13,
          decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryColor, width: 2)),
        ),
        /* 
        inactiveColor: AppColors.primaryColor,
        activeColor: AppColors.primaryColor, */
        endThumbIcon: Container(
          height: 13,
          width: 13,
          decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryColor, width: 2)),
        ),
        onChanged: (value) {
          _values = value;
          lowerValue = _values.start;
          upperValue = _values.end;
          controller.refreshState();
        },
      ),
    );
  }

  Future<bool> _sessionSplit(TaskRescheduleController controller) async {
    PmSessionModel session = PmSessionModel(
        id: controller.user!.userId,
        startDate: getFormattedDatefromDate(lowerValue),
        endDate: getFormattedDatefromDate(upperValue),
        userId: controller.filteredAvailableTeachers[selectedIndex].id);
    PmSessionSplitModel model = PmSessionSplitModel(
        batchTimeTableId: widget.timeTable.id, session: session);
    return //true;
        await controller.splitSession(model);
  }

  String getFormattedDatefromDate(DateTime dt) {
    String formattedDate = "";
    formattedDate = DateFormat("yyyy-MM-ddTHH:mm:ss.SSS'Z'")
        .format(dt); //DateFormat("yyyy-MM-ddTHH:mm:ssZ").format(dt);
    return formattedDate;
  }

  _refreshHomeData(HomeController hmController) {
    hmController.refreshHomeData();
  }
}
