import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/custom_back_button.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/web_site_static_texts_model.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/custom_sliver_delegate.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsAndConditionsView extends StatefulWidget {
  final WebsiteStaticTextsModel? termsAndConditionsData;
  const TermsAndConditionsView({super.key, this.termsAndConditionsData});

  @override
  State<TermsAndConditionsView> createState() => _TermsAndConditionsViewState();
}

class _TermsAndConditionsViewState extends State<TermsAndConditionsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Container(
            padding: const EdgeInsets.only(left: 30, right: 30),
            child: ScrollConfiguration(
              behavior: NoGlowScrollBehaviour(),
              child: CustomScrollView(slivers: [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: SliverAppBarDelegate(
                      minHeight: 86, maxHeight: 86, child: titleRow()),
                ),
                SliverList(
                    delegate: SliverChildListDelegate(
                        [dataCard(), verticalSpace(29)]))
              ]),
            ),
          ),
        ));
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
            "Terms & Conditions",
            maxLines: 1,
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                color: AppColors.titleBlack,
                fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget dataCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 23),
      decoration: BoxDecoration(
          color: AppColors.profileGrey,
          borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.termsAndConditionsData!.content!.isNotEmpty
              ? _plainText(widget.termsAndConditionsData!.content!)
              : _plainText("No details found"),
        ],
      ),
    );
  }

  Widget _plainText(String text) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w400,
          color: AppColors.titleBlack,
          height: 1.52,
          fontSize: 11),
    );
  }

  Widget _titleText(String text) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w600,
          color: AppColors.titleBlack,
          fontSize: 15),
    );
  }
}
