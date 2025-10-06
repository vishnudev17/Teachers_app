import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';

class SearchField extends StatefulWidget {
  final String? hintText;
  final TextEditingController? controller;
  final bool autofocus;
  final bool? readOnly;
  final Function()? onTap;
  final Function(String)? onSubmitData;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  const SearchField({
    Key? key,
    this.hintText,
    this.autofocus = false,
    this.controller,
    this.onSubmitData,
    this.onChanged,
    this.onFieldSubmitted,
    this.readOnly,
    this.onTap,
  }) : super(key: key);

  @override
  _SearchFieldState createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.titleBlack,
            fontSize: 15),
        autofocus: widget.autofocus,
        readOnly: widget.readOnly ?? false,
        enabled: true,
        onTap: widget.onTap,
        onFieldSubmitted: widget.onFieldSubmitted,
        onChanged: widget.onChanged,
        textAlign: TextAlign.left,
        cursorHeight: 15,
        cursorColor: AppColors.titleBlack,
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.textFieldFill,
          isDense: true,
          isCollapsed: true,
          counter: const SizedBox(),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 10, right: 7),
            child: InkWell(
                onTap: () async {
                  await widget.onSubmitData!(widget.controller!.text);
                },
                child: Image.asset(
                  Utils.getAssetPng("ic_search"),
                  height: 15,
                )),
          ),
          prefixIconConstraints: const BoxConstraints(
              maxHeight: 50, maxWidth: 50, minHeight: 20, minWidth: 20),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.primaryColor),
              borderRadius: BorderRadius.circular(10)),
          errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(10)),
          errorStyle: const TextStyle(fontFamily: "PlusJakartaSans"),
          border: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.transparent),
              borderRadius: BorderRadius.circular(10)),
          enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.transparent),
              borderRadius: BorderRadius.circular(10)),
          hintText: widget.hintText,
          hintStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.lightGrey,
              fontSize: 15),
        ));
  }
}
