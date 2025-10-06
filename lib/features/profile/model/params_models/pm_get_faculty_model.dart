import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmGetFacultyByIdModel {
  String id;

  PmGetFacultyByIdModel({
    required this.id,
  });

  factory PmGetFacultyByIdModel.fromJson(Map<String, dynamic> json) =>
      PmGetFacultyByIdModel(
        id: ConvertService.convertString(json["id"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };

  static List<PmGetFacultyByIdModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmGetFacultyByIdModel> pros =
          list.map((data) => PmGetFacultyByIdModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmGetFacultyByIdModel copyItem() => PmGetFacultyByIdModel(
        id: id,
      );

  List<PmGetFacultyByIdModel> copyItems(List<PmGetFacultyByIdModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
