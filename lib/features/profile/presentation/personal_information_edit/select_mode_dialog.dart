import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class SelectModeDialog extends StatefulWidget {
  final Function(ImageSource) onSelect;
  const SelectModeDialog({Key? key, required this.onSelect}) : super(key: key);

  @override
  State<SelectModeDialog> createState() => _SelectModeDialogState();
}

class _SelectModeDialogState extends State<SelectModeDialog> {
  int selectedCard = -1;
  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      titlePadding: const EdgeInsets.only(left: 24, top: 24),
      title: Text(
        "Choose",
        style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w600,
            color: AppColors.titleBlack,
            fontSize: 18),
      ),
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            cardSelector("ic_camera", "Camera", 0),
            dividerLine(),
            cardSelector("ic_gallery", "Gallery", 1)
          ],
        )
      ],
    );
  }

  Widget cardSelector(String svg, String card, int selected) {
    return InkWell(
      focusColor: AppColors.transparent,
      hoverColor: AppColors.transparent,
      splashColor: AppColors.transparent,
      highlightColor: AppColors.transparent,
      onTap: () {
        setState(() {
          selectedCard = selected;
          if (selectedCard == 0) {
            widget.onSelect(ImageSource.camera);
          } else {
            widget.onSelect(ImageSource.gallery);
          }
        });
        Navigator.pop(context);
      },
      child: SizedBox(
        height: 108,
        width: 80,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 72,
              width: 72,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selectedCard == selected
                      ? AppColors.primaryColor
                      : AppColors.primaryColor.withOpacity(0.2)),
              child: SvgPicture.asset(
                Utils.getAssetSvg(svg),
                color: selectedCard == selected
                    ? AppColors.white
                    : AppColors.primaryColor,
                height: 32,
              ),
            ),
            verticalSpace(8),
            Text(
              card,
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  color: AppColors.titleBlack,
                  fontSize: 12),
            )
          ],
        ),
      ),
    );
  }

  Widget dividerLine() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 1,
            width: 24,
            color: AppColors.dividerGrey,
          ),
          horizontalSpace(4),
          Text(
            "OR",
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w500,
                color: AppColors.titleBlack,
                fontSize: 14),
          ),
          horizontalSpace(4),
          Container(
            height: 1,
            width: 24,
            color: AppColors.dividerGrey,
          ),
        ],
      ),
    );
  }
}
