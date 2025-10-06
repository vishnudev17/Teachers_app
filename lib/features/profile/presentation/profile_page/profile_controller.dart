import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/data/auth_local_user_repo.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/user.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/get_contact_details/get_contact_details_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/get_faculty/get_faculty_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/data/updateFaculty/update_faculty_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_all_website_static_texts_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_contact_details_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/api_models/api_get_faculty_by_id_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/contact_details_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/web_site_static_texts_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_get_faculty_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_update_faculty_model.dart';

import '../../data/get_website_static_texts/get_website_static_texts_service.dart';

class ProfileController extends ChangeNotifier {
  FacultyModel faculty = FacultyModel();
  PmGetFacultyByIdModel model = PmGetFacultyByIdModel(id: "");

  // static texts
  List<WebsiteStaticTextsModel> websiteStaticData = <WebsiteStaticTextsModel>[];

  // contact details
  ContactDetailsModel contactDetails = ContactDetailsModel();

  //user details and access token fetching
  AuthLocalUserRepo authLocalUserRepo = AuthLocalUserRepo();
  User? user;
  bool initialLoading = false;
  bool isLoading = false;

  _initialLoadingUpdate(bool value) {
    initialLoading = value;
    notifyListeners();
  }

  ProfileController() {
    setData();
  }

  setData() async {
    user = await authLocalUserRepo.getUser();
    model = PmGetFacultyByIdModel(id: user!.userId);
    _getFacultyData();
  }

  _getFacultyData() async {
    _initialLoadingUpdate(true);
    try {
      faculty = await GetFacultyService().get(model);
      ApiGetAllWebsiteStaticTextsModel result =
          await GetWebsiteStaticTextsService().get();
      websiteStaticData = result.content!;
      ApiGetContactDetailsModel getContactDetail =
          await GetContactDetailsService().get();
      contactDetails = getContactDetail.content ?? ContactDetailsModel();
    } catch (_) {
      _initialLoadingUpdate(false);
    }
    _initialLoadingUpdate(false);
  }

  _isLoadingUpdate(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<bool> updateFaculty(PmUpdateFacultyModel model) async {
    _isLoadingUpdate(true);
    ApiGetFacultyByIdModel res = await UpdateFacultyService().update(model);
    _isLoadingUpdate(false);
    if (res.content != null) {
      updateProfileDetails(res.content!);
      Fluttertoast.showToast(
          msg: res.comment ?? "Profile Updated Successfully",
          toastLength: Toast.LENGTH_LONG);
      return true;
    } else {
      Fluttertoast.showToast(
          msg: res.comment ?? "Failed to update profile",
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_LONG);
      return false;
    }
  }

  updateProfileDetails(FacultyModel facultyData) {
    faculty.userGender = facultyData.userGender!;
    faculty.qualification = facultyData.qualification!;
    faculty.experience = facultyData.experience!;
    faculty.address = facultyData.address!;
    notifyListeners();
  }
}
