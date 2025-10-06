import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';

class CustomBackButton extends StatefulWidget {
  const CustomBackButton({super.key, this.onTap});
  final Function()? onTap;

  @override
  State<CustomBackButton> createState() => _CustomBackButtonState();
}

class _CustomBackButtonState extends State<CustomBackButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      width: 20,
      child: TextButton(
          style: TextButton.styleFrom(
            alignment: Alignment.center,
            foregroundColor: AppColors.dividerGrey,
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
            backgroundColor: AppColors.white,
            tapTargetSize: MaterialTapTargetSize.padded,
          ),
          onPressed: widget.onTap ??
              () {
                context.pop();
              },
          child: Image.asset(
            Utils.getAssetPng("ic_back_arrrow"),
            fit: BoxFit.cover,
            color: AppColors.backArrowGrey,
            alignment: Alignment.center,
          )),
    );
  }
}
