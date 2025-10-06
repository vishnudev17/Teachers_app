import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmUpdateAdditionalTaskModel {
  String? id;
  String? description;
  String? additionalTaskSettingId;
  String? additionalTaskSettingName;
  String startDate;
  String endDate;
  String userId;
  int? unitCount;

  PmUpdateAdditionalTaskModel({
    this.id,
    this.description,
    this.additionalTaskSettingId,
    this.additionalTaskSettingName,
    required this.startDate,
    required this.endDate,
    required this.userId,
    this.unitCount,
  });

  factory PmUpdateAdditionalTaskModel.fromJson(Map<String, dynamic> json) =>
      PmUpdateAdditionalTaskModel(
        id: ConvertService.convertString(json["id"]),
        description: ConvertService.convertString(json["description"]),
        additionalTaskSettingId:
            ConvertService.convertString(json["additionalTaskSettingId"]),
        additionalTaskSettingName:
            ConvertService.convertString(json["additionalTaskSettingName"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
        userId: ConvertService.convertString(json["userId"]),
        unitCount: ConvertService.convertInt(json["unitCount"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "description": description,
        "additionalTaskSettingId": additionalTaskSettingId,
        "additionalTaskSettingName": additionalTaskSettingName,
        "startDate": startDate,
        "endDate": endDate,
        "userId": userId,
        "unitCount": unitCount,
      };

  static List<PmUpdateAdditionalTaskModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmUpdateAdditionalTaskModel> pros = list
          .map((data) => PmUpdateAdditionalTaskModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmUpdateAdditionalTaskModel copyItem() => PmUpdateAdditionalTaskModel(
      id: id,
      description: description,
      additionalTaskSettingId: additionalTaskSettingId,
      additionalTaskSettingName: additionalTaskSettingName,
      startDate: startDate,
      endDate: endDate,
      userId: userId,
      unitCount: unitCount);

  List<PmUpdateAdditionalTaskModel> copyItems(
      List<PmUpdateAdditionalTaskModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
