import 'package:flutter/material.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/contact_details_model.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactusView extends StatefulWidget {
  final ContactDetailsModel? contactDetails;
  const ContactusView({super.key, this.contactDetails});

  @override
  State<ContactusView> createState() => _ContactusViewState();
}

class _ContactusViewState extends State<ContactusView> {
  double width = 0;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return SimpleDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      children: [items()],
    );
  }

  Widget items() {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title(),
          verticalSpace(22),
          _contentColumn("Phone No.", widget.contactDetails!.contactNumber!),
          verticalSpace(20),
          _contentColumn("E-mail ID", widget.contactDetails!.contantEmail!),
          verticalSpace(20),
          _contentColumn("Address", widget.contactDetails!.contantAddress!),
        ],
      ),
    );
  }

  Widget _title() {
    return Text(
      "Contact Us",
      style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w600,
          color: AppColors.titleBlack,
          fontSize: 15),
    );
  }

  Widget _contentColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w400,
              color: AppColors.titleBlack,
              fontSize: 12),
        ),
        verticalSpace(10),
        Text(
          value,
          style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w500,
              color: AppColors.titleBlack,
              height: 1.52,
              fontSize: 12),
        ),
      ],
    );
  }
}
