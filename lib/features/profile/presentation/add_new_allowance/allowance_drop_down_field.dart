import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_types_model.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class AllowanceDropDownField extends StatefulWidget {
  const AllowanceDropDownField({
    Key? key,
    required this.label,
    required this.items,
    this.selectedItem,
    this.validator,
    this.dropdownValue,
    this.hint,
  }) : super(key: key);
  final String label;
  final List<AllowanceTypesModel> items;
  final AllowanceTypesModel? dropdownValue;
  final Function(AllowanceTypesModel)? selectedItem;
  final Function? validator;
  final String? hint;
  @override
  _AllowanceDropDownFieldState createState() => _AllowanceDropDownFieldState();
}

class _AllowanceDropDownFieldState extends State<AllowanceDropDownField> {
  AllowanceTypesModel? dropdownValue;
  @override
  void initState() {
    dropdownValue =
        widget.dropdownValue!.value == 0 ? null : widget.dropdownValue!;
    super.initState();
  }

  setupInitialData() {
    dropdownValue =
        widget.dropdownValue!.value == 0 ? null : widget.dropdownValue!;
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
              value == null ? value = AllowanceTypesModel() : value = value;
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
            onChanged: (AllowanceTypesModel? newValue) {
              setState(() {
                dropdownValue = newValue;
              });
              dropdownValue = newValue!;
              widget.selectedItem!(dropdownValue!);
            },
            items: widget.items.map<DropdownMenuItem<AllowanceTypesModel>>(
                (AllowanceTypesModel value) {
              return DropdownMenuItem<AllowanceTypesModel>(
                value: value,
                child: Text(/* value.name! */ value.key!),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
