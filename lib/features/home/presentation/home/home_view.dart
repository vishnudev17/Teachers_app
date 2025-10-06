import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/custom_date_picker.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/delete_additional_task/delete_confirmation_dialog.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/filter_view.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/home_controller.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/task_reschedule/task_reschedule_view.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/profile_page/profile_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/app_utility.dart';
import 'package:goethe_teachers_mobile_app/utils/custom_sliver_delegate.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../routing/app_router.dart';
import '../../model/ui/add_new_task_extra_model.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  double width = 0;
  HomeController? controller;

  final _scrollController = ScrollController();

  _lazyLoad() async {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!controller!.isLoading) {
          controller?.loadMoreData();
        }
      }
    });
  }

  @override
  void initState() {
    _lazyLoad();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;

    return MultiProvider(
        providers: [
          ChangeNotifierProvider<HomeController>(
              create: (_) => HomeController()),
          ChangeNotifierProvider<DatePickerController>(
              create: (_) => DatePickerController())
        ],
        child: Consumer<HomeController>(
          builder: (context, value, child) {
            controller = value;
            return SafeArea(
              child: Container(
                color: AppColors.white,
                child: Stack(children: [
                  ScrollConfiguration(
                    behavior: NoGlowScrollBehaviour(),
                    child: CustomScrollView(
                        controller: _scrollController,
                        slivers: [
                          SliverPersistentHeader(
                            pinned: true,
                            delegate: SliverAppBarDelegate(
                                minHeight: 90,
                                maxHeight: 90,
                                child: _titleCard(value)),
                          ),
                          SliverPersistentHeader(
                            pinned: false,
                            delegate: SliverAppBarDelegate(
                                minHeight: 0,
                                maxHeight: 105,
                                child: _customDatePicker(value)),
                          ),
                          /*  SliverPersistentHeader(
                            pinned: true,
                            delegate: SliverAppBarDelegate(
                                minHeight: 55,
                                maxHeight: 55,
                                child: _filterRow(value)),
                          ), */
                          SliverList(
                              delegate: SliverChildListDelegate([
                            // _taskDateListView(),
                            timeTableList(value),
                            value.isLoading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : const SizedBox()
                          ]))
                        ]),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20, bottom: 17),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: _addButton(),
                    ),
                  )
                ]),
              ),
            );
          },
        ));
  }

  Widget _titleCard(HomeController controller) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getFormatedDate(DateTime.now()),
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.lightGrey,
                    fontSize: 9),
              ),
              verticalSpace(3),
              Text(
                "All Tasks",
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

  Widget _customDatePicker(HomeController controller) {
    return Container(
      height: 120,
      width: width,
      color: AppColors.white,
      child: ScrollConfiguration(
        behavior: NoGlowScrollBehaviour(),
        child: SingleChildScrollView(
          child: CustomDatePicker(
            onPickedDate: (String pickedDate) {
              if (!controller.isLoading) {
                resetToInitial(controller);
                controller.updateTimeTbListByDate(DateTime.parse(pickedDate));
              }
            },
          ),
        ),
      ),
    );
  }

  resetToInitial(HomeController controller) {
    controller.allTimeTables = [];
    controller.currentTimeTables = [];
    controller.alladditionalTasks = [];
    controller.currentadditionalTasks = [];
    controller.allBatches = [];
    controller.timeTableDates = [];
    controller.tmtblPageCount = 0;
    controller.adTskPageCount = 0;
  }

  Widget _filterRow(HomeController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      color: AppColors.white,
      child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [_filterButton(controller)]),
    );
  }

  Widget _filterButton(HomeController controller) {
    return SizedBox(
      width: 15,
      height: 15,
      child: TextButton(
          style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              alignment: Alignment.center,
              backgroundColor: AppColors.transparent,
              foregroundColor: AppColors.green,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
          onPressed: () {
            _filter();
          },
          child: Image.asset(Utils.getAssetPng("ic_filter"))),
    );
  }

  Widget timeTableList(HomeController controller) {
    if (controller.initialLoading) {
      return const Padding(
        padding: EdgeInsets.only(top: 120),
        child: Center(child: CircularProgressIndicator()),
      );
    } else {
      return _taskDateListView(controller);
    }
  }

  Widget _taskDateListView(HomeController controller) {
    return controller.timeTableDates.isEmpty
        ? emptyHolder()
        : ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            primary: true,
            scrollDirection: Axis.vertical,
            padding:
                const EdgeInsets.only(left: 30, right: 30, bottom: 70, top: 10),
            itemCount: controller.timeTableDates.length,
            itemBuilder: (context, index) {
              return _taskDateListViewTile(
                  index, controller.timeTableDates[index], controller);
            });
  }

  Widget emptyHolder() {
    return Column(children: [
      verticalSpace(92),
      SizedBox(
        height: 286,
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
                  color: AppColors.lightGrey,
                  fontSize: 16),
            )
          ],
        ),
      ),
    ]);
  }

  Widget _taskDateListViewTile(
      int index, String date, HomeController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _listDateTitle(date),
        verticalSpace(15),
        taskList(index, date, controller)
      ],
    );
  }

  Widget taskList(int index, String date, HomeController controller) {
    List<TimeTableModel> tmTbList = controller.getTimeTableByDate(date);
    List<AdditionalTaskModel> addnTskList =
        controller.getAdditionalTaskByDate(date);
    List<Object> combineList = [...tmTbList, ...addnTskList];
    return ListView.builder(
        primary: false,
        itemCount: combineList.length,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        padding: const EdgeInsets.only(bottom: 10),
        itemBuilder: (context, index) {
          return _tileDesider(index, combineList[index], controller);
        });
  }

  Widget _tileDesider(int index, Object data, HomeController controller) {
    if (data is TimeTableModel) {
      return _taskTile(index, data, controller);
    } else if (data is AdditionalTaskModel) {
      return _additionalTaskTile(index, data, controller);
    } else {
      return const SizedBox();
    }
  }

  Widget _listDateTitle(String date) {
    DateTime dt = DateTime.parse(date);
    return RichText(
      text: TextSpan(
        text: "${_getMonthDate(dt)}   ",
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.titleBlack,
            fontSize: 15),
        children: <TextSpan>[
          TextSpan(
              text: _getWeekDayDate(dt),
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.lightGrey,
                  fontSize: 9)),
        ],
      ),
    );
  }

  Widget _taskTile(
      int index, TimeTableModel timeTable, HomeController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 19),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
          color: getBatchTileColor(timeTable.courseLevel!, controller),
          borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            // "Lorem Ipsum is simply dummy the printing and typesetting...",
            "${timeTable.classRoomName!} ${timeTable.courseType!}",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.titleBlack,
                fontSize: 14),
          ),
          verticalSpace(12),
          Text(
            // "03:00 PM To 4:00 PM",
            "${controller.getDateStringToFormattedTime(timeTable.startDate!)} To ${controller.getDateStringToFormattedTime(timeTable.endDate!)}",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.lightGrey,
                fontSize: 12),
          ),
          verticalSpace(22),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _resheduleRow(timeTable, controller),
              _tileStatus(timeTable)
            ],
          )
        ],
      ),
    );
  }

  Widget _additionalTaskTile(int index, AdditionalTaskModel additionalTask,
      HomeController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 19),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
          color: AppColors.filterLightGreen.withOpacity(0.3),
          border: Border.all(color: AppColors.primaryColor, width: 0.2),
          borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            // "Lorem Ipsum is simply dummy the printing and typesetting...",
            additionalTask.description!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.titleBlack,
                fontSize: 14),
          ),
          verticalSpace(12),
          Text(
            // "03:00 PM To 4:00 PM",
            "${controller.getDateStringToFormattedTime(additionalTask.startDate!)} To ${controller.getDateStringToFormattedTime(additionalTask.endDate!)}",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.lightGrey,
                fontSize: 12),
          ),
          verticalSpace(22),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _additionalTaskTileStatus(additionalTask),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                //mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _editButton(additionalTask, controller),
                  horizontalSpace(5),
                  _deleteButton(additionalTask, controller),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _editButton(
      AdditionalTaskModel additionalTask, HomeController controller) {
    return SizedBox(
      width: 64,
      height: 27,
      child: TextButton(
        style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            alignment: Alignment.center,
            backgroundColor: AppColors.filterLightGreen.withOpacity(0.7),
            foregroundColor: AppColors.primaryColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10))),
        onPressed: () {
          context.goNamed(AppRoute.addNewTask.name,
              extra: AddNewTaskExtraModel(
                  homeController: controller, additionalTask: additionalTask));
        },
        child: Text(
          "Edit",
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.filterTextGreen,
              fontSize: 9),
        ),
      ),
    );
  }

  Widget _deleteButton(
      AdditionalTaskModel additionalTask, HomeController controller) {
    return /* controller.isButtonLoading &&
            additionalTask.id == controller.currentTaskId
        ? Container(
            width: 84,
            alignment: Alignment.center,
            child: const SizedBox(
              height: 27,
              width: 27,
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                ),
              ),
            ),
          )
        : */
        SizedBox(
      width: 64,
      height: 27,
      child: TextButton(
        style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            alignment: Alignment.center,
            backgroundColor: AppColors.batchOrange,
            foregroundColor: AppColors.green,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10))),
        onPressed: () {
          /*controller.currentTaskId = additionalTask
              .id!;  
                _deleteAdditionalTask(additionalTask, controller); */
          _confirmDelete(additionalTask, controller);
        },
        child: Text(
          "Delete",
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w500, color: AppColors.white, fontSize: 9),
        ),
      ),
    );
  }

  Widget _resheduleRow(TimeTableModel timeTable, HomeController controller) {
    return Row(
      children: [
        Container(
          /*  height: 27,
          width: 27, */
          padding: const EdgeInsets.all(8),
          alignment: Alignment.center,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
              color: getBatchColor(timeTable.courseLevel!, controller),
              shape: BoxShape.circle),
          child: Text(
            //"A1",
            timeTable.courseLevel!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.white,
                fontSize: 12),
          ),
        ),
        horizontalSpace(10),
        _reSheduleButton(timeTable, controller),
      ],
    );
  }

  Widget _reSheduleButton(TimeTableModel timeTable, HomeController controller) {
    return SizedBox(
      width: 84,
      height: 27,
      child: TextButton(
        style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            alignment: Alignment.center,
            backgroundColor: AppColors.primaryColor,
            foregroundColor: AppColors.green,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10))),
        onPressed: () {
          _reAssignTask(timeTable, controller);
        },
        child: Text(
          "Re-shedule",
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w500, color: AppColors.white, fontSize: 9),
        ),
      ),
    );
  }

  Widget _tileStatus(TimeTableModel timeTable) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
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
          //"Exam"
          timeTable.courseType!,
          maxLines: 1,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.lightGrey,
              fontSize: 10),
        )
      ],
    );
  }

  Widget _addButton() {
    return SizedBox(
      height: 55,
      width: 55,
      child: FloatingActionButton(
        heroTag: "addNewTask",
        onPressed: () {
          context.goNamed(AppRoute.addNewTask.name,
              extra: AddNewTaskExtraModel(homeController: controller));
        },
        elevation: 2.7,
        backgroundColor: AppColors.primaryColor,
        child: const SizedBox(
            height: 64,
            width: 64,
            child: Icon(
              Icons.add,
              color: AppColors.white,
              size: 30,
            )),
      ),
    );
  }

  Widget _additionalTaskTileStatus(AdditionalTaskModel additionalTask) {
    return _getAdditionalTaskStatus(additionalTask.additionalTaskStatus!)
            .isNotEmpty
        ? Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                    color: _getAdditionaTaskStatusColor(
                        additionalTask.additionalTaskStatus!),
                    shape: BoxShape.circle),
              ),
              horizontalSpace(6),
              Text(
                _getAdditionalTaskStatus(additionalTask.additionalTaskStatus!),
                maxLines: 1,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.lightGrey,
                    fontSize: 10),
              )
            ],
          )
        : const SizedBox();
  }

  Color getBatchColor(String batchName, HomeController controller) {
    return AppUtility.getBatchColor(batchName);
  }

  Color getBatchTileColor(String batchName, HomeController controller) {
    if (batchName == "A1") {
      return AppColors.batchTileBlue;
    } else if (batchName == "A2") {
      return AppColors.batchTileOrange;
    } else if (batchName == "B1") {
      return AppColors.batchTileGreen;
    } else if (batchName == "B2") {
      return AppColors.batchTileYellow;
    } else if (batchName == "C1") {
      return AppColors.batchTileRed;
    } else if (batchName == "C2") {
      return AppColors.batchTileViolet;
    } else {
      return AppColors.batchTileOrange;
    }
  }

  Color getStatusColor(String status) {
    return AppUtility.getCourseTypeColor(status);
  }

  String _getWeekDayDate(DateTime date) {
    String formattedDate = "";
    formattedDate = DateFormat("EEEE").format(date);
    return formattedDate;
  }

  String _getMonthDate(DateTime date) {
    String formattedDate = "";
    formattedDate = DateFormat("MMM d").format(date);
    return formattedDate;
  }

  String _getFormatedDate(DateTime currentDate) {
    String formattedDate = "";
    formattedDate = DateFormat("d EEEE y").format(currentDate);
    return formattedDate;
  }

  _filter() {
    showDialog(
        context: context,
        builder: (context) => FilterView(
              filter: (List<int> mainFilter, List<int> subFilter) {},
            ));
  }

  _reAssignTask(TimeTableModel timeTable, HomeController controller) {
    showDialog(
        context: context,
        builder: (context) => TaskRescheduleView(
              timeTable: timeTable,
              homeController: controller,
            ));
  }

/*   _deleteAdditionalTask(AdditionalTaskModel task, HomeController controller) {
    PmDeleteAdditionalTaskModel model =
        PmDeleteAdditionalTaskModel(id: task.id);
    controller.deleteAdditionalTask(model);
  } */

  _confirmDelete(AdditionalTaskModel task, HomeController controller) {
    showDialog(
        context: context,
        builder: (context) => DeleteConfirmationDialog(
              message: "Do you want to delete this task?",
              additionalTask: task,
              homeController: controller,
            ));
  }

  String _getAdditionalTaskStatus(int status) {
    String value = "";
    switch (status) {
      case 1:
        value = "Initiated";
        break;
      case 2:
        value = "Approved";
        break;
      case 4:
        value = "Rejected";
        break;
      default:
        value = "";
    }
    return value;
  }

  Color _getAdditionaTaskStatusColor(int status) {
    Color clr = AppColors.arrowDarkGrey;
    switch (status) {
      case 1:
        clr = AppColors.statusYellow;
        break;
      case 2:
        clr = AppColors.examGreen;
        break;
      case 4:
        clr = Colors.redAccent;
        break;
      default:
        clr = AppColors.arrowDarkGrey;
    }
    return clr;
  }
}
