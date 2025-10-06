import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class GenderCheckBox extends StatefulWidget {
  const GenderCheckBox({
    required this.label,
    required this.items,
    this.selectedIndex,
    Key? key,
    required this.onSelected,
    this.validator,
  }) : super(key: key);
  final void Function(String) onSelected;
  final String label;
  final List<String> items;
  final Function? validator;
  final int? selectedIndex;
  @override
  State<GenderCheckBox> createState() => _GenderCheckBoxState();
}

class _GenderCheckBoxState extends State<GenderCheckBox> {
  int selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex ?? -1;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label,
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w400,
                  color: AppColors.titleBlack,
                  fontSize: 12)),
          verticalSpace(14),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                widget.items.length,
                (index) => InkWell(
                  highlightColor: AppColors.transparent,
                  splashColor: AppColors.transparent,
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                    if (selectedIndex != -1) {
                      widget.onSelected(widget.items[selectedIndex]);
                    }
                  },
                  child: Row(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: AppColors.filterLightGreen,
                            borderRadius: BorderRadius.circular(5)),
                        height: 25,
                        width: 25,
                        child: SvgPicture.asset(
                          Utils.getAssetSvg('ic_checked'),
                          color: selectedIndex == index
                              ? AppColors.backArrowGrey
                              : AppColors.filterLightGreen,
                          height: 10,
                        ),
                      ),
                      horizontalSpace(10),
                      Text(
                        widget.items[index],
                        style: GoogleFonts.montserrat(
                            fontWeight: selectedIndex == index
                                ? FontWeight.w500
                                : FontWeight.w400,
                            color: selectedIndex == index
                                ? AppColors.backArrowGrey
                                : AppColors.filterTextGreen),
                      )
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
