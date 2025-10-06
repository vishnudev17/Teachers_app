import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:goethe_teachers_mobile_app/common_widgets/custom_back_button.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_faculty_details_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_update_faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/personal_information_edit/custom_text_field.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/personal_information_edit/gender_checkbox.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/personal_information_edit/select_mode_dialog.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/profile_page/profile_controller.dart';
import 'package:goethe_teachers_mobile_app/utils/app_colors.dart';
import 'package:goethe_teachers_mobile_app/utils/custom_sliver_delegate.dart';
import 'package:goethe_teachers_mobile_app/utils/scroll_behaviour.dart';
import 'package:goethe_teachers_mobile_app/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class PersonalInformationEditView extends StatefulWidget {
  const PersonalInformationEditView({super.key});

  @override
  State<PersonalInformationEditView> createState() =>
      _PersonalInformationEditViewState();
}

class _PersonalInformationEditViewState
    extends State<PersonalInformationEditView> {
  File? pickedImage;
  final ImagePicker imagePicker = ImagePicker();

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _qualificationController =
      TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  String selGender = '';
  int genderIintial = -1;
  List<String> gender = ['Male', 'Female', 'other'];

  @override
  void dispose() {
    _qualificationController.dispose();
    _experienceController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  setInitData(FacultyModel faculty) {
    _qualificationController.text = faculty.qualification!;
    _experienceController.text = faculty.experience!;
    _addressController.text = faculty.address!;
    genderIintial = faculty.userGender!;
    selGender = gender[faculty.userGender!];
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileController>(builder: (context, value, child) {
      setInitData(value.faculty);
      return Scaffold(
          bottomNavigationBar: _footer(value),
          backgroundColor: AppColors.white,
          body: SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ScrollConfiguration(
                behavior: NoGlowScrollBehaviour(),
                child: CustomScrollView(slivers: [
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: SliverAppBarDelegate(
                        minHeight: 82, maxHeight: 82, child: _backButton()),
                  ),
                  SliverList(
                      delegate: SliverChildListDelegate([
                    _profileImage(value),
                    editProfileForm(),
                  ]))
                ]),
              ),
            ),
          ));
    });
  }

  Widget _backButton() {
    return Container(
        color: AppColors.white,
        padding: const EdgeInsets.only(top: 41, bottom: 30),
        child:  Row(
          children: [CustomBackButton(), Spacer()],
        ));
  }

  Widget _profileImage(ProfileController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 31),
      child: SizedBox(
        height: 170,
        child: Stack(children: [
          Center(
            child: Container(
                height: 147,
                width: 147,
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(shape: BoxShape.circle),
                child: pickedImage != null
                    ? Image.file(
                        pickedImage!,
                        fit: BoxFit.cover,
                      )
                    : controller.faculty.profileImageUrl != null ||
                            controller.faculty.profileImageUrl!.isNotEmpty
                        ? Image.network(controller.faculty.profileImageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, url, error) =>
                                _placeHolder())
                        : _placeHolder()),
          ),
          Align(alignment: Alignment.bottomCenter, child: _editButton())
        ]),
      ),
    );
  }

  Widget _placeHolder() {
    return Image.asset(
      Utils.getAssetPng("img_profile"),
      fit: BoxFit.cover,
    );
  }

  Widget _editButton() {
    return SizedBox(
      height: 28,
      width: 28,
      child: FloatingActionButton(
        onPressed: () {
          selectMode();
        },
        elevation: 0,
        backgroundColor: AppColors.titleBlack,
        shape: const CircleBorder(
          side: BorderSide(color: AppColors.white, width: 1),
        ),
        child: SizedBox(
          height: 28,
          width: 28,
          child: SvgPicture.asset(
            Utils.getAssetSvg("ic_profile_edit"),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget editProfileForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          GenderCheckBox(
            label: "Faculty Gender",
            items: gender,
            selectedIndex: genderIintial,
            onSelected: (selectedValue) {
              selGender = selectedValue;
            },
          ),
          CustomTextField(
            label: "Qualification",
            controller: _qualificationController,
            /*  validator: (value) {
                return emptyValidate(value);
              } */
          ),
          CustomTextField(
            label: "Experience",
            controller: _experienceController,
            /* validator: (value) {
                return emptyValidate(value);
              } */
          ),
          CustomTextField(
            label: "Address",
            maxLines: 4,
            controller: _addressController,
            /*  validator: (value) {
                return emptyValidate(value);
              } */
          ),
        ],
      ),
    );
  }

  Widget _footer(ProfileController controller) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [_footerButton(controller)])),
    );
  }

  Widget _footerButton(ProfileController controller) {
    return controller.isLoading
        ? const SizedBox(
            height: 27,
            width: 27,
            child: CircularProgressIndicator(
              strokeWidth: 3,
            ))
        : SizedBox(
            width: 66,
            height: 27,
            child: TextButton(
              style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.center,
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.green,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
              onPressed: () async {
                //if (_formKey.currentState!.validate()) {
                bool success = await _updateFaculty(controller);
                if (success) {
                  context.pop();
                }
                //}
              },
              child: Text(
                "Update",
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w500,
                    color: AppColors.white,
                    fontSize: 9),
              ),
            ),
          );
  }

  Future<bool> _updateFaculty(ProfileController controller) async {
    PmFacultyDetailsModel facultyDt = PmFacultyDetailsModel(
        address: _addressController.text,
        qualification: _qualificationController.text,
        userGender: gender.indexWhere((element) => element == selGender),
        experience: _experienceController.text);
    PmUpdateFacultyModel model = PmUpdateFacultyModel(
        facultyDetails: facultyDt, facultyPic: pickedImage);
    return await controller.updateFaculty(model);
  }

  static bool emptyValidate(String value) {
    return value.isEmpty ? false : true;
  }

  selectMode() {
    showDialog(
        context: context,
        builder: (context) {
          return SelectModeDialog(
            onSelect: (source) {
              pickImage(source);
            },
          );
        });
  }

  void pickImage(ImageSource source) async {
    try {
      XFile? imagePicked = await imagePicker.pickImage(source: source);
      if (imagePicked != null) {
        setState(() {
          pickedImage = File(imagePicked.path);
        });
      }
    } catch (_) {}
  }
}
