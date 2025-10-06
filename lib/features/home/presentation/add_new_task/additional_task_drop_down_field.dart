import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_type_model.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class AdditionalTaskDropDownField extends StatefulWidget {
  const AdditionalTaskDropDownField({
    Key? key,
    required this.label,
    required this.items,
    this.selectedItem,
    this.validator,
    this.dropdownValue,
    this.hint,
  }) : super(key: key);
  final String label;
  final List<AdditionalTaskTypeModel> items;
  final AdditionalTaskTypeModel? dropdownValue;
  final Function(AdditionalTaskTypeModel)? selectedItem;
  final Function? validator;
  final String? hint;
  @override
  _AdditionalTaskDropDownFieldState createState() =>
      _AdditionalTaskDropDownFieldState();
}

class _AdditionalTaskDropDownFieldState
    extends State<AdditionalTaskDropDownField> {
  AdditionalTaskTypeModel? dropdownValue;
  @override
  void initState() {
    dropdownValue =
        widget.dropdownValue!.id!.isEmpty ? null : widget.dropdownValue!;
    super.initState();
  }

  setupInitialData() {
    dropdownValue =
        widget.dropdownValue!.id!.isEmpty ? null : widget.dropdownValue!;
  }

  @override
  Widget build(BuildContext context) {
    setupInitialData();
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label,
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w400,
                  color: AppColors.titleBlack,
                  fontSize: 12)),
          verticalSpace(7),
          DropdownButtonFormField(
            borderRadius: BorderRadius.circular(8),
            dropdownColor: AppColors.textFieldFill,
            value: dropdownValue,
            validator: (value) {
              value == null ? value = AdditionalTaskTypeModel() : value = value;
              if (widget.validator != null && !widget.validator!(value)) {
                return "Please enter a valid ${widget.label.toLowerCase()}";
              }
              return null;
            },
            autovalidateMode: AutovalidateMode.onUserInteraction,
            icon: Image.asset(
              Utils.getAssetPng("ic_down_arrow"),
              color: AppColors.arrowDarkGrey,
            ),
            iconSize: 10,
            elevation: 0,
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                color: AppColors.titleBlack,
                fontSize: 12),
            decoration: InputDecoration(
                filled: true,
                isDense: true,
                counter: const SizedBox(),
                fillColor: AppColors.textFieldFill,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
                focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.white),
                    borderRadius: BorderRadius.circular(8)),
                errorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.transparent),
                    borderRadius: BorderRadius.circular(8)),
                errorStyle: const TextStyle(),
                border: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.transparent),
                    borderRadius: BorderRadius.circular(8)),
                enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.transparent),
                    borderRadius: BorderRadius.circular(8)),
                hintText: widget.hint,
                hintStyle: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w400,
                    color: AppColors.titleBlack.withOpacity(0.4),
                    fontSize: 12)),
            onChanged: (AdditionalTaskTypeModel? newValue) {
              setState(() {
                dropdownValue = newValue;
              });
              dropdownValue = newValue!;
              widget.selectedItem!(dropdownValue!);
            },
            items: widget.items.map<DropdownMenuItem<AdditionalTaskTypeModel>>(
                (AdditionalTaskTypeModel value) {
              return DropdownMenuItem<AdditionalTaskTypeModel>(
                value: value,
                child: Text(value.name!),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
