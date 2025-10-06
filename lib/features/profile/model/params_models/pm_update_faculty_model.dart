import 'dart:io';

import 'package:goethe_teachers_mobile_app/features/profile/model/params_models/pm_faculty_details_model.dart';

class PmUpdateFacultyModel {
  File? facultyPic;
  PmFacultyDetailsModel? facultyDetails;

  PmUpdateFacultyModel({
    this.facultyPic,
    this.facultyDetails,
  });

  factory PmUpdateFacultyModel.fromJson(Map<String, dynamic> json) =>
      PmUpdateFacultyModel(
        facultyPic: json["facultyPic"],
        facultyDetails: json["facultyDetails"],
      );

  Map<String, dynamic> toJson() => {
        "facultyPic": facultyPic,
        "facultyDetails": facultyDetails!.toJson(),
      };

  static List<PmUpdateFacultyModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmUpdateFacultyModel> pros =
          list.map((data) => PmUpdateFacultyModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmUpdateFacultyModel copyItem() => PmUpdateFacultyModel(
        facultyPic: facultyPic,
        facultyDetails: facultyDetails,
      );

  List<PmUpdateFacultyModel> copyItems(List<PmUpdateFacultyModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
