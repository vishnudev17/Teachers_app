import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmGetAvailableTeachersModel {
  String? id;
  String? startDate;
  String? endDate;

  PmGetAvailableTeachersModel({
    this.id = "",
    this.startDate = "",
    this.endDate = "",
  });

  factory PmGetAvailableTeachersModel.fromJson(Map<String, dynamic> json) =>
      PmGetAvailableTeachersModel(
        id: ConvertService.convertString(json["id"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "startDate": startDate,
        "endDate": endDate,
      };

  static List<PmGetAvailableTeachersModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmGetAvailableTeachersModel> pros = list
          .map((data) => PmGetAvailableTeachersModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmGetAvailableTeachersModel copyItem() => PmGetAvailableTeachersModel(
        id: id,
        startDate: startDate,
        endDate: endDate,
      );

  List<PmGetAvailableTeachersModel> copyItems(
      List<PmGetAvailableTeachersModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
