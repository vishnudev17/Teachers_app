import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/contact_us/contact_us_view.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/logout/logout_confirmation_dialog.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/profile_page/profile_controller.dart';
import 'package:goethe_teachers_mobile_app/routing/app_router.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  double screenHeight = 0;
  double screenWidth = 0;
  @override
  Widget build(BuildContext context) {
    screenHeight = MediaQuery.of(context).size.height;
    screenWidth = MediaQuery.of(context).size.width;
    return Consumer<ProfileController>(builder: (context, value, child) {
      return Scaffold(
        body: Container(
          height: screenHeight,
          width: screenWidth,
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: ScrollConfiguration(
            behavior: NoGlowScrollBehaviour(),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _profileDetails(value),
                  _profileTabs(value),
                  verticalSpace(20)
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _profileDetails(ProfileController controller) {
    return Container(
      padding: const EdgeInsets.only(top: 113, bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
              height: 147,
              width: 147,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: controller.faculty.profileImageUrl != null ||
                      controller.faculty.profileImageUrl!.isNotEmpty
                  ? Image.network(controller.faculty.profileImageUrl!,
                      fit: BoxFit.cover,
                      loadingBuilder: (BuildContext context, Widget child,
                          ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return _placeHolder();
                      },
                      errorBuilder: (context, url, error) => _placeHolder())
                  : _placeHolder()),
          verticalSpace(20),
          Row(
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
          ),
          verticalSpace(10),
          Text(
            //"Daniel Vincent",
            "${controller.faculty.firstName!} ${controller.faculty.lastName!}",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                color: AppColors.titleBlack,
                fontSize: 18),
          ),
        ],
      ),
    );
  }

  Widget _placeHolder() {
    return Image.asset(
      Utils.getAssetPng("img_profile"),
      fit: BoxFit.cover,
    );
  }

  Color getColor(bool type) {
    if (type) {
      return AppColors.arrowDarkGrey;
    } else {
      return AppColors.green;
    }
  }

  Widget _profileTabs(ProfileController controller) {
    return Column(
      children: [
        profileRow("Personal Information", "ic_personal_info", () {
          context.goNamed(AppRoute.personalInformation.name);
        }),
        verticalSpace(15),
        profileRow("Allowance", "ic_allowance", () {
          context.goNamed(AppRoute.allowance.name);
        }, isSvgIcon: true),
        verticalSpace(15),
        profileRow("Contact Us", "ic_contact_us", () {
          _contactus(controller);
        }),
        verticalSpace(15),
        profileRow("Privacy Policy", "ic_privacy_policy", () {
          context.goNamed(AppRoute.privacypolicy.name,
              extra: controller.websiteStaticData
                  .singleWhere((element) => element.staticTextType == 1));
        }),
        verticalSpace(15),
        profileRow("Terms & Conditions", "ic_terms_conditions", () {
          context.goNamed(AppRoute.termsAndConditions.name,
              extra: controller.websiteStaticData
                  .singleWhere((element) => element.staticTextType == 2));
        }),
        verticalSpace(15),
        profileRow("Logout", "ic_logout", () {
          _logout();
        }),
      ],
    );
  }

  Widget profileRow(String label, String icon, Function()? ontap,
      {bool isSvgIcon = false}) {
    return SizedBox(
      height: 48,
      child: TextButton(
        style: TextButton.styleFrom(
          alignment: Alignment.centerLeft,
          foregroundColor: AppColors.lightGrey,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 23),
          backgroundColor: AppColors.profileGrey,
        ),
        onPressed: ontap,
        child: Row(
          children: [
            Container(
              height: 14,
              width: 14,
              decoration: const BoxDecoration(),
              child: isSvgIcon
                  ? SvgPicture.asset(
                      Utils.getAssetSvg(icon),
                      fit: BoxFit.contain,
                    )
                  : Image.asset(
                      Utils.getAssetPng(icon),
                      fit: BoxFit.contain,
                    ),
            ),
            horizontalSpace(17),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  color: AppColors.titleBlack,
                  fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  _contactus(ProfileController controller) {
    showDialog(
        context: context,
        builder: (context) => ContactusView(
              contactDetails: controller.contactDetails,
            ));
  }

  _logout() {
    showDialog(
      context: context,
      builder: (context) => LogoutConfirmationDialog(
        message: "Do you wish to logout ?",
        title: "Confirm",
        confirmText: "Log out",
        confirmTextColor: Colors.red,
      ),
    );
  }
}
