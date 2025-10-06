import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmGetUserActivitiesModel {
  String? id;
  String? startDate;
  String? endDate;

  PmGetUserActivitiesModel({
    this.id = "",
    this.startDate = "",
    this.endDate = "",
  });

  factory PmGetUserActivitiesModel.fromJson(Map<String, dynamic> json) =>
      PmGetUserActivitiesModel(
        id: ConvertService.convertString(json["id"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "startDate": startDate,
        "endDate": endDate,
      };

  static List<PmGetUserActivitiesModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmGetUserActivitiesModel> pros =
          list.map((data) => PmGetUserActivitiesModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmGetUserActivitiesModel copyItem() => PmGetUserActivitiesModel(
        id: id,
        startDate: startDate,
        endDate: endDate,
      );

  List<PmGetUserActivitiesModel> copyItems(
      List<PmGetUserActivitiesModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
