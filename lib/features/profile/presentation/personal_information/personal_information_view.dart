import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/custom_back_button.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/profile_page/profile_controller.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PersonalInformationView extends StatefulWidget {
  const PersonalInformationView({super.key});

  @override
  State<PersonalInformationView> createState() =>
      _PersonalInformationViewState();
}

class _PersonalInformationViewState extends State<PersonalInformationView> {
  List<String> gender = ['Male', 'Female', 'other'];

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileController>(builder: (context, value, child) {
      return Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: AppColors.white,
          body: SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ScrollConfiguration(
                behavior: NoGlowScrollBehaviour(),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _backButton(),
                      _profileImage(value),
                      _editBtnWithCard(value)
                    ],
                  ),
                ),
              ),
            ),
          ));
    });
  }

  Widget _backButton() {
    return const Padding(
      padding: EdgeInsets.only(top: 41, bottom: 30),
      child: CustomBackButton(),
    );
  }

  Widget _profileImage(ProfileController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Center(
        child: Container(
            height: 147,
            width: 147,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: controller.faculty.profileImageUrl != null ||
                    controller.faculty.profileImageUrl!.isNotEmpty
                ? Image.network(controller.faculty.profileImageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, url, error) => _placeHolder())
                : _placeHolder()),
      ),
    );
  }

  Widget _placeHolder() {
    return Image.asset(
      Utils.getAssetPng("img_profile"),
      fit: BoxFit.cover,
    );
  }

  Widget _editBtnWithCard(ProfileController controller) {
    return Column(
      children: [_profileCard(controller), editButtonRow()],
    );
  }

  Widget _profileCard(ProfileController controller) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18), topRight: Radius.circular(18)),
        color: AppColors.profileGrey,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 17),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Faculty Name",
                        maxLines: 1,
                        style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w400,
                            color: AppColors.lightGrey,
                            fontSize: 9),
                      ),
                      verticalSpace(6),
                      Text(
                        "${controller.faculty.firstName!} ${controller.faculty.lastName!}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w600,
                            color: AppColors.titleBlack,
                            fontSize: 12),
                      ),
                    ],
                  ),
                ),
                _employeeStatus(controller)
              ],
            ),
          ),
          verticalSpace(15),
          const Divider(
            color: AppColors.dividerGrey,
          ),
          verticalSpace(18),
          controller.faculty.phoneNumber != ""
              ? _detailsRow("Phone Number", controller.faculty.phoneNumber!)
              : const SizedBox(),
          controller.faculty.phoneNumber != ""
              ? verticalSpace(12)
              : const SizedBox(),
          controller.faculty.email != ""
              ? _detailsRow("E-mail ID", controller.faculty.email!)
              : const SizedBox(),
          controller.faculty.email != "" ? verticalSpace(12) : const SizedBox(),
//
          gender[controller.faculty.userGender!] != ""
              ? _detailsRow("Gender", gender[controller.faculty.userGender!])
              : const SizedBox(),
          gender[controller.faculty.userGender!] != ""
              ? verticalSpace(12)
              : const SizedBox(),
          controller.faculty.qualification != ""
              ? _detailsRow("Qualification", controller.faculty.qualification!)
              : const SizedBox(),
          controller.faculty.qualification != ""
              ? verticalSpace(12)
              : const SizedBox(),
          controller.faculty.experience != ""
              ? _detailsRow("Experience", controller.faculty.experience!)
              : const SizedBox(),
          controller.faculty.experience != ""
              ? verticalSpace(12)
              : const SizedBox(),
          controller.faculty.address != ""
              ? _detailsRow("Address", controller.faculty.address!, maxlines: 2)
              : const SizedBox(),
          controller.faculty.address != ""
              ? verticalSpace(12)
              : const SizedBox(),
          controller.faculty.panNumber != ""
              ? _detailsRow("PAN", controller.faculty.panNumber!)
              : const SizedBox(),
          controller.faculty.panNumber != ""
              ? verticalSpace(12)
              : const SizedBox(),
          controller.faculty.accountNumber != ""
              ? _detailsRow("Account No", controller.faculty.accountNumber!)
              : const SizedBox(),
          controller.faculty.accountNumber != ""
              ? verticalSpace(12)
              : const SizedBox(),
        ],
      ),
    );
  }

  Widget _employeeStatus(ProfileController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 7,
          width: 7,
          decoration: BoxDecoration(
              color: getColor(controller.faculty.isPartime!),
              shape: BoxShape.circle),
        ),
        horizontalSpace(7),
        Text(
          controller.faculty.isPartime!
              ? "Partime Employee"
              : "Permanent Employee",
          maxLines: 1,
          style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w500,
              color: AppColors.lightGrey,
              fontSize: 9),
        )
      ],
    );
  }

  Widget _detailsRow(String label, String value, {int maxlines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 16,
        right: 16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _labels(label),
          horizontalSpace(3),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                value,
                maxLines: maxlines,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w400,
                    color: AppColors.titleBlack,
                    fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _labels(String label) {
    return SizedBox(
      width: 130,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            maxLines: 1,
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w400,
                color: AppColors.titleBlack,
                fontSize: 12),
          ),
          Text(
            ":",
            maxLines: 1,
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w400,
                color: AppColors.titleBlack,
                fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _editButton() {
    return SizedBox(
      height: 64,
      width: 64,
      child: FloatingActionButton(
        onPressed: () {
          context.goNamed(AppRoute.personalInformationEdit.name);
        },
        elevation: 0,
        backgroundColor: AppColors.titleBlack,
        shape: const CircleBorder(
          side: BorderSide(color: AppColors.white, width: 3),
        ),
        child: SizedBox(
          height: 64,
          width: 64,
          child: SvgPicture.asset(
            Utils.getAssetSvg("ic_profile_edit"),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget editButtonRow() {
    return SizedBox(
      height: 64,
      child: Stack(
        children: [
          Container(
            height: 30,
            decoration: const BoxDecoration(
                color: AppColors.profileGrey,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18))),
          ),
          Align(alignment: Alignment.bottomCenter, child: _editButton())
        ],
      ),
    );
  }

  Color getColor(bool type) {
    if (type) {
      return AppColors.arrowDarkGrey;
    } else {
      return AppColors.green;
    }
  }
}
