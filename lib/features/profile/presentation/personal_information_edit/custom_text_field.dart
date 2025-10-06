import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    Key? key,
    required this.label,
    this.controller,
    this.errorMessage,
    this.keyboardType,
    this.obscureText = false,
    this.textCapitalization,
    this.onTap,
    this.readOnly,
    this.maxLines,
    this.textInputAction,
    this.hint,
    this.autoFocus,
    this.enabled,
    this.maxLength,
    this.suffix,
    this.validator,
    this.onChanged,
    this.prefix,
    this.borderRadius,
    this.scrollpadding,
    this.inputFormatter,
  }) : super(key: key);
  final String label;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final Function? validator;
  final bool obscureText;
  final String? errorMessage;
  final TextCapitalization? textCapitalization;
  final bool? readOnly;
  final Function? onTap;
  final int? maxLines;
  final bool? autoFocus;
  final String? hint;
  final TextInputAction? textInputAction;
  final bool? enabled;
  final int? maxLength;
  final Widget? suffix;
  final Widget? prefix;
  final double? borderRadius;
  final double? scrollpadding;
  final List<TextInputFormatter>? inputFormatter;
  final Function(String)? onChanged;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool obscureText = false;

  @override
  Widget build(BuildContext context) {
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
          TextFormField(
            enableInteractiveSelection: true,
            inputFormatters: widget.inputFormatter,
            textAlign: TextAlign.start,
            enableSuggestions: false,
            autocorrect: false,
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                color: AppColors.titleBlack,
                fontSize: 12),
            readOnly: widget.readOnly ?? false,
            enabled: widget.enabled ?? true,
            textInputAction: widget.textInputAction ?? TextInputAction.next,
            textCapitalization:
                widget.textCapitalization ?? TextCapitalization.words,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            onChanged: widget.onChanged,
            onTap: () {
              if (widget.onTap != null) {
                widget.onTap!();
              }
            },
            validator: (value) {
              if (widget.validator != null && !widget.validator!(value)) {
                return widget.errorMessage ??
                    "Please enter a valid ${widget.label.toLowerCase()}";
              }
              return null;
            },
            obscureText: widget.obscureText,
            controller: widget.controller,
            maxLines: widget.maxLines ?? 1,
            maxLength: widget.maxLength,
            obscuringCharacter: '*',
            keyboardType: widget.keyboardType,
            cursorColor: AppColors.primaryColor,
            cursorHeight: 20,
            scrollPadding: widget.scrollpadding != null
                ? EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom +
                        widget.scrollpadding!)
                : const EdgeInsets.all(20.0),
            decoration: InputDecoration(
                filled: true,
                isDense: true,
                counter: const SizedBox(),
                fillColor: AppColors.textFieldFill,
                suffixIcon: widget.suffix,
                suffixIconConstraints: const BoxConstraints(maxWidth: 50),
                prefixIcon: widget.prefix,
                prefixIconConstraints: const BoxConstraints(
                  maxHeight: 18,
                  maxWidth: 18 + 35,
                  minHeight: 18,
                  minWidth: 18 + 35,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
                focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.white),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 8)),
                focusedErrorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.transparent),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 8)),
                errorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.transparent),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 8)),
                errorStyle: const TextStyle(),
                border: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.transparent),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 8)),
                enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.transparent),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 8)),
                hintText: widget.hint,
                hintStyle: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w400,
                    color: AppColors.titleBlack.withOpacity(0.4),
                    fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
