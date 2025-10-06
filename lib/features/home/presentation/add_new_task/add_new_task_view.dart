import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_type_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_insert_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/params_models/pm_update_additional_task_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/add_new_task/add_new_task_controller.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/add_new_task/custom_date_field.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/add_new_task/additional_task_drop_down_field.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/home_controller.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/personal_information_edit/custom_text_field.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/custom_sliver_delegate.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../../common_widgets/custom_back_button.dart';

class AddNewTaskView extends StatefulWidget {
  final HomeController homeController;
  final AdditionalTaskModel? additionalTask;
  const AddNewTaskView(
      {super.key, this.additionalTask, required this.homeController});

  @override
  State<AddNewTaskView> createState() => _AddNewTaskViewState();
}

class _AddNewTaskViewState extends State<AddNewTaskView> {
  final _formKey = GlobalKey<FormState>();
  AddNewTaskController? controller;

  final TextEditingController _taskController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _remarkController = TextEditingController();
  final TextEditingController _noOfPapersCorrectedController =
      TextEditingController();

  AdditionalTaskTypeModel selectedDuty = AdditionalTaskTypeModel();
  DateTime pickedDate = DateTime.now();
  DateTime _initialowerValue = DateTime.now();
  DateTime _initialupperValue = DateTime.now().add(const Duration(days: 1));

  DateTime lowerValue = DateTime.now();
  DateTime upperValue = DateTime(2026, 01, 01);

  SfRangeValues _values = SfRangeValues(
      DateTime.now().add(const Duration(hours: 5)),
      DateTime.now().add(const Duration(hours: 12)));

  bool _editFlag = true;

  @override
  void dispose() {
    _taskController.dispose();
    _dateController.dispose();
    _remarkController.dispose();
    _noOfPapersCorrectedController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    if (widget.additionalTask != null) {
      setupDataifEdit();
    } else {
      _dateController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      final DateFormat dtFormater = DateFormat('dd-MM-yyyy');
      pickedDate = dtFormater.parse(dtFormater.format(pickedDate));
      setupLowerAndUpperValues(pickedDate);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AddNewTaskController>(
            create: (_) => AddNewTaskController()),
      ],
      child: Consumer<AddNewTaskController>(builder: (context, value, child) {
        controller = value;
        dutyselectionOnEdit(value);
        return Scaffold(
            backgroundColor: AppColors.white,
            bottomNavigationBar: _footer(value),
            body: SafeArea(
                child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ScrollConfiguration(
                behavior: NoGlowScrollBehaviour(),
                child: CustomScrollView(slivers: [
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: SliverAppBarDelegate(
                        minHeight: 82, maxHeight: 82, child: titleRow()),
                  ),
                  SliverList(
                      delegate: SliverChildListDelegate([
                    addNewTaskForm(value),
                  ]))
                ]),
              ),
            )));
      }),
    );
  }

  Widget titleRow() {
    return Container(
      color: AppColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const CustomBackButton(),
          horizontalSpace(20),
          Text(
            widget.additionalTask != null ? "Edit Task" : "New task",
            maxLines: 1,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.titleBlack,
                fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget addNewTaskForm(AddNewTaskController controller) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AdditionalTaskDropDownField(
            label: "Task",
            items: controller.additionalTasks,
            selectedItem: (value) {
              selectedDuty = value;
              _editFlag = false;
              if (selectedDuty.name == "Paper Correction " ||
                  selectedDuty.id == "4043559a-b7ea-4cb5-a71c-61f837e46cf6") {
                controller.updateNoOfPapersInUI(true);
              } else {
                _noOfPapersCorrectedController.clear();
                if (controller.isNoOfPapersNeeded) {
                  controller.updateNoOfPapersInUI(false);
                }
              }
            },
            dropdownValue: selectedDuty.id != "" ? selectedDuty : selectedDuty,
            validator: (AdditionalTaskTypeModel value) {
              /* 
              value == null
                  ? value = AdditionalTaskTypeModel.initData()
                  : value = value; */
              return emptyValidate(value.id!);
            },
          ),
          CustomDateField(
              label: "Pick the Date",
              prefix: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Image.asset(
                  Utils.getAssetPng('ic_date'),
                  //height: 14,
                ),
              ),
              dateController: _dateController,
              onChanged: (DateTime pickedDateData) {
                pickedDate = pickedDateData;
                setupLowerAndUpperValues(pickedDate);
                setState(() {});
              },
              validator: (value) {
                return emptyValidate(value);
              }),
          _customRangePicker(),
          verticalSpace(14),
          controller.isNoOfPapersNeeded
              ? CustomTextField(
                  label: "Number of Papers Corrected",
                  controller: _noOfPapersCorrectedController,
                  maxLines: 1,
                  scrollpadding: 200,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    return emptyValidate(value);
                  })
              : const SizedBox(),
          verticalSpace(14),
          CustomTextField(
              label: "Remarks",
              controller: _remarkController,
              maxLines: 6,
              scrollpadding: 200,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                return emptyValidate(value);
              }),
          verticalSpace(45),
        ],
      ),
    );
  }

  Widget _customRangePicker() {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Pick the Time",
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w400,
                  color: AppColors.titleBlack,
                  fontSize: 12)),
          verticalSpace(7),
          _expandedView(),
        ],
      ),
    );
  }

  Widget _expandedView() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(
          color: AppColors.textFieldFill,
          borderRadius: BorderRadius.circular(10)),
      child: Column(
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
          _rangeSlider()
        ],
      ),
    );
  }

  Widget _rangeSlider() {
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
          setState(() {
            _values = value;
            lowerValue = _values.start;
            upperValue = _values.end;
          });
        },
      ),
    );
  }

  Widget _footer(AddNewTaskController controller) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
          height: 72,
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [_footerButton(controller)])),
    );
  }

  Widget _footerButton(AddNewTaskController controller) {
    return Center(
        child: controller.isLoading
            ? const Center(
                child: SizedBox(
                    height: 27,
                    width: 27,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                    )),
              )
            : SizedBox(
                width: 70,
                height: 27,
                child: TextButton(
                  style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.center,
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: AppColors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10))),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      if (widget.additionalTask != null) {
                        bool success = await _updateAdditionalTask(controller);
                        if (success) {
                          _refreshHomeData(widget.homeController);
                          context.pop();
                        }
                      } else {
                        bool success = await _insertAdditionalTask(controller);
                        if (success) {
                          _refreshHomeData(widget.homeController);
                          context.pop();
                        }
                      }
                    }
                  },
                  child: Text(
                    widget.additionalTask != null ? "Edit Task" : "Add Task",
                    style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                        fontSize: 9),
                  ),
                ),
              ));
  }

  _refreshHomeData(HomeController hmController) {
    hmController.refreshHomeData();
  }

  Future<bool> _insertAdditionalTask(AddNewTaskController controller) async {
    PmInsertAdditionalTaskModel model = PmInsertAdditionalTaskModel(
        description: _remarkController.text,
        additionalTaskSettingId: selectedDuty.id,
        additionalTaskSettingName: selectedDuty.name,
        startDate: getFormattedDatefromDate(lowerValue),
        endDate: getFormattedDatefromDate(upperValue),
        unitCount: controller.isNoOfPapersNeeded
            ? ConvertService.convertInt(_noOfPapersCorrectedController.text)
            : 0
        /*  userId: controller.user!.userId */
        );
    return await controller.insertAdditionalTask(model);
  }

  Future<bool> _updateAdditionalTask(AddNewTaskController controller) async {
    PmUpdateAdditionalTaskModel model = PmUpdateAdditionalTaskModel(
        id: widget.additionalTask!.id,
        description: _remarkController.text,
        additionalTaskSettingId: selectedDuty.id,
        additionalTaskSettingName: selectedDuty.name,
        startDate: getFormattedDatefromDate(lowerValue),
        endDate: getFormattedDatefromDate(upperValue),
        unitCount: controller.isNoOfPapersNeeded
            ? ConvertService.convertInt(_noOfPapersCorrectedController.text)
            : 0,
        userId: controller.user!.userId);
    return await controller.updateAdditionalTask(model);
  }

  static bool emptyValidate(String value) {
    return value.isEmpty ? false : true;
  }

  String getFormattedDatefromDate(DateTime dt) {
    String formattedDate = "";
    formattedDate = DateFormat("yyyy-MM-ddTHH:mm:ss.SSS'Z'").format(dt);
    return formattedDate;
  }

  setupLowerAndUpperValues(DateTime data) {
    DateTime workTimeData = DateTime(data.year, data.month, data.day, 8);
    _initialowerValue = workTimeData;
    _initialupperValue = workTimeData.add(const Duration(hours: 12));
    lowerValue = workTimeData.add(const Duration(hours: 2));
    upperValue = workTimeData.add(const Duration(hours: 4));
    _values = SfRangeValues(lowerValue, upperValue);
  }

  setupDataifEdit() {
    DateTime dt = DateTime.parse(widget.additionalTask!.startDate!);
    _dateController.text = DateFormat('dd-MM-yyyy').format(dt);
    final DateFormat dtFormater = DateFormat('dd-MM-yyyy');
    pickedDate = dtFormater.parse(dtFormater.format(dt));
    DateTime workTimeData = DateTime(dt.year, dt.month, dt.day, 8);
    _initialowerValue = workTimeData;
    _initialupperValue = workTimeData.add(const Duration(hours: 12));
    lowerValue = DateTime.parse(widget.additionalTask!.startDate!);
    upperValue = DateTime.parse(widget.additionalTask!.endDate!);
    _values = SfRangeValues(lowerValue, upperValue);
    _remarkController.text = widget.additionalTask!.description!;
  }

  dutyselectionOnEdit(AddNewTaskController controller) {
    if (widget.additionalTask != null) {
      if (_editFlag) {
        selectedDuty = controller.getAdditionalTaskTypeFromId(
            widget.additionalTask!.additionalTaskSettingId!);
        if (selectedDuty.name == "Paper Correction " ||
            selectedDuty.id == "4043559a-b7ea-4cb5-a71c-61f837e46cf6") {
          _noOfPapersCorrectedController.text =
              ConvertService.convertString(widget.additionalTask!.unitCount);

          WidgetsBinding.instance.addPostFrameCallback((_) => {
                if (!controller.isEditDataFetched)
                  {
                    controller.isEditDataFetched = true,
                    controller.updateNoOfPapersInUI(
                      true,
                    )
                  }
              });
        }
      }
    }
  }
}
