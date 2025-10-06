import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/custom_back_button.dart';
import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/add_new_task/custom_date_field.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_types_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_create_allowance_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/add_new_allowance/add_new_allowance_controller.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/add_new_allowance/allowance_drop_down_field.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/allowance/allowance_controller.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/personal_information_edit/custom_text_field.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/custom_sliver_delegate.dart';
import 'package:goethe_teachers_mobile_app/utils/form_validators.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddNewAllowanceView extends StatefulWidget {
  final AllowanceController allowanceController;
  final AllowanceModel? allowanceData;
  const AddNewAllowanceView(
      {super.key, required this.allowanceController, this.allowanceData});

  @override
  State<AddNewAllowanceView> createState() => _AddNewAllowanceViewState();
}

class _AddNewAllowanceViewState extends State<AddNewAllowanceView> {
  final _formKey = GlobalKey<FormState>();
  AddNewAllowanceController? controller;
  AllowanceTypesModel selectedAllowance =
      AllowanceTypesModel(key: "", value: 0);
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _remarkController = TextEditingController();

  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();

  @override
  void dispose() {
    _startDateController.dispose();
    _endDateController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    if (widget.allowanceData != null) {
      setupDataifEdit();
    } else {
      //start date
      _startDateController.text = DateFormat('dd-MM-yyyy').format(startDate);
      final DateFormat dtFormater = DateFormat('dd-MM-yyyy');
      startDate = dtFormater.parse(dtFormater.format(startDate));
      //end date
      _endDateController.text = DateFormat('dd-MM-yyyy').format(endDate);
      endDate = dtFormater.parse(dtFormater.format(endDate));
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AddNewAllowanceController>(
            create: (_) => AddNewAllowanceController()),
      ],
      child:
          Consumer<AddNewAllowanceController>(builder: (context, value, child) {
        controller = value;
        allowanceTypeSelectionOnEdit(value);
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
                  addNewAllowanceForm(value),
                ]))
              ]),
            ),
          )),
        );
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
            /*  widget.Allowance != null ? "Edit Allowance" : */ "New Allowance",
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

  Widget addNewAllowanceForm(AddNewAllowanceController controller) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllowanceDropDownField(
            label: "Allowance",
            items: controller.allowanceSettings,
            selectedItem: (value) {
              selectedAllowance = value;
            },
            dropdownValue: selectedAllowance.value != 0 /* id != "" */
                ? selectedAllowance
                : selectedAllowance,
            validator: (AllowanceTypesModel value) {
              /* value == null
                  ? value = AllowanceTypesModel.initData()
                  : value = value; */
              return TextFieldValidation.emptyValidate(
                  /* value.id! */ value.key!);
            },
          ),
          CustomDateField(
              label: "Start Date",
              prefix: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Image.asset(
                  Utils.getAssetPng('ic_date'),
                  //height: 14,
                ),
              ),
              dateController: _startDateController,
              onChanged: (DateTime pickedStartDateData) {
                startDate = pickedStartDateData;
              },
              validator: (value) {
                return TextFieldValidation.emptyValidate(value);
              }),
          verticalSpace(14),
          CustomDateField(
              label: "End Date",
              prefix: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Image.asset(
                  Utils.getAssetPng('ic_date'),
                  //height: 14,
                ),
              ),
              dateController: _endDateController,
              onChanged: (DateTime pickedEndDateData) {
                endDate = pickedEndDateData;
              },
              validator: (value) {
                return TextFieldValidation.emptyValidate(value);
              }),
          verticalSpace(14),
          CustomTextField(
              label: "Remarks",
              controller: _remarkController,
              maxLines: 6,
              scrollpadding: 200,
              validator: (value) {
                return TextFieldValidation.emptyValidate(value);
              }),
          verticalSpace(45),
          //_footerButton(controller),
        ],
      ),
    );
  }

  Widget _footer(AddNewAllowanceController controller) {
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

  Widget _footerButton(AddNewAllowanceController controller) {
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
                width: 80,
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
                      bool success = await _insertAllowance(
                          controller, widget.allowanceController);
                      if (success) {
                        _refreshAllowanceData(widget.allowanceController);
                        context.pop();
                      }
                      /* if (widget.allowanceData != null) {
                        bool success = await _updateAllowance(controller);
                        if (success) {
                          _refreshAllowanceData(widget.allowanceController);
                          context.pop();
                        }
                      } else {
                          bool success = await _insertAllowance(controller);
                      if (success) {
                        _refreshAllowanceData(widget.allowanceController);
                        context.pop();
                      }
                      } */
                    }
                  },
                  child: Text(
                    /*  widget.allowanceData != null ? "Edit Allowance" : */ "Add Allowance",
                    style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                        fontSize: 9),
                  ),
                ),
              ));
  }

  _refreshAllowanceData(AllowanceController allowanceController) {
    allowanceController.refreshAllowanceData();
  }

  Future<bool> _insertAllowance(AddNewAllowanceController controller,
      AllowanceController allowanceController) async {
    PmCreateAllowanceModel model = PmCreateAllowanceModel(
        description: _remarkController.text,
        startDate: getFormattedDatefromDate(
            DateFormat('dd-MM-yyyy').parse(_startDateController.text)),
        endDate: getFormattedDatefromDate(
            DateFormat('dd-MM-yyyy').parse(_endDateController.text)),
        allowanceType:
            selectedAllowance.value != null ? selectedAllowance.value! : 0);
    return await controller.insertAllowance(model, allowanceController);
  }

  String getFormattedDatefromDate(DateTime dt) {
    String formattedDate = "";
    formattedDate = DateFormat("yyyy-MM-ddTHH:mm:ss.SSS'Z'").format(dt);
    return formattedDate;
  }

  allowanceTypeSelectionOnEdit(AddNewAllowanceController controller) {
    if (widget.allowanceData != null) {
      selectedAllowance = controller.getAllowanceTypeFromId(
          ConvertService.convertInt(
              widget.allowanceData!.allowanceSettingsId!));
    }
  }

  setupDataifEdit() {
    DateTime startdt = DateTime.parse(widget.allowanceData!.startDate!);
    DateTime endDt = DateTime.parse(widget.allowanceData!.endDate!);
    _startDateController.text = DateFormat('dd-MM-yyyy').format(startdt);
    _endDateController.text = DateFormat('dd-MM-yyyy').format(endDt);
    final DateFormat dtFormater = DateFormat('dd-MM-yyyy');
    startDate = dtFormater.parse(dtFormater.format(startdt));
    endDate = dtFormater.parse(dtFormater.format(endDt));
    _remarkController.text = widget.allowanceData!.description!;
  }
}
