import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmFacultyDetailsModel {
  int? userGender;
  String? address;
  String? qualification;
  String? experience;

  PmFacultyDetailsModel({
    this.userGender = 0,
    this.address = "",
    this.qualification = "",
    this.experience = "",
  });

  factory PmFacultyDetailsModel.fromJson(Map<String, dynamic> json) =>
      PmFacultyDetailsModel(
        userGender: ConvertService.convertInt(json["userGender"]),
        address: ConvertService.convertString(json["address"]),
        qualification: ConvertService.convertString(json["qualification"]),
        experience: ConvertService.convertString(json["experience"]),
      );

  Map<String, dynamic> toJson() => {
        "userGender": userGender,
        "address": address,
        "qualification": qualification,
        "experience": experience,
      };

  static List<PmFacultyDetailsModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmFacultyDetailsModel> pros =
          list.map((data) => PmFacultyDetailsModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmFacultyDetailsModel copyItem() => PmFacultyDetailsModel(
        userGender: userGender,
        address: address,
        qualification: qualification,
        experience: experience,
      );

  List<PmFacultyDetailsModel> copyItems(List<PmFacultyDetailsModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
