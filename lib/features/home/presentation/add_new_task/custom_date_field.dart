import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/personal_information_edit/custom_text_field.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class CustomDateField extends StatefulWidget {
  final TextEditingController dateController;
  final String label;
  final Function? validator;
  final String? errorMessage;
  final Function? onChanged;
  final Widget? prefix;
  final bool? readOnly;
  final DateTime? intialDate;
  const CustomDateField({
    Key? key,
    required this.dateController,
    required this.label,
    this.validator,
    this.errorMessage,
    this.onChanged,
    this.readOnly,
    this.prefix,
    this.intialDate,
  }) : super(key: key);

  @override
  State<CustomDateField> createState() => _CustomDateFieldState();
}

DateTime selectedDate = DateTime.now();
var dateFormat = DateFormat('dd-M-yyyy');
TextEditingController startdata = TextEditingController();

class _CustomDateFieldState extends State<CustomDateField> {
  @override
  Widget build(BuildContext context) {
    return CustomTextField(
        readOnly: true,
        label: widget.label,
        controller: widget.dateController,
        errorMessage: widget.errorMessage,
        prefix: widget.prefix,
        borderRadius: 15,
        onChanged: (value) {
          widget.onChanged;
        },
        onTap: widget.readOnly ?? true
            ? () async {
                DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1980),
                    lastDate: DateTime(2050),
                    builder: (BuildContext context, Widget? child) {
                      return Theme(
                          child: child!,
                          data: ThemeData.light().copyWith(
                            colorScheme: const ColorScheme.light(
                              primary: AppColors.primaryColor,
                              secondary: AppColors.primaryColor,
                            ),
                            textTheme: GoogleFonts.montserratTextTheme(),
                          ));
                    });
                if (pickedDate != null) {
                  setState(() {
                    selectedDate = pickedDate;
                    startdata = TextEditingController(
                      text: dateFormat.format(pickedDate),
                    );
                  });
                  widget.dateController.text = dateFormat.format(pickedDate);
                  if (widget.onChanged != null) {
                    widget.onChanged!(pickedDate);
                  }
                  // print(pickedDate);
                }
              }
            : () {},
        validator: widget.validator);
  }

  DateTime selectDate(String? startDate) {
    String date = startDate!;
    DateTime selectDate = DateFormat('dd-M-yyyy').parse(date);
    return selectDate;
  }
}
