import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class AdditionalTaskModel {
  String? id;
  String? description;
  String? additionalTaskSettingId;
  String? additionalTaskSettingName;
  String? startDate;
  String? endDate;
  String? employeeName;
  String? userId;
  String? createdBy;
  int? additionalTaskStatus;
  int? unitCount;

  AdditionalTaskModel({
    this.id,
    this.description,
    this.additionalTaskSettingId,
    this.additionalTaskSettingName,
    this.startDate,
    this.endDate,
    this.employeeName,
    this.userId,
    this.createdBy,
    this.additionalTaskStatus,
    this.unitCount,
  });

  factory AdditionalTaskModel.fromJson(Map<String, dynamic> json) =>
      AdditionalTaskModel(
        id: ConvertService.convertString(json["id"]),
        description: ConvertService.convertString(json["description"]),
        additionalTaskSettingId:
            ConvertService.convertString(json["additionalTaskSettingId"]),
        additionalTaskSettingName:
            ConvertService.convertString(json["additionalTaskSettingName"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
        employeeName: ConvertService.convertString(json["employeeName"]),
        userId: ConvertService.convertString(json["userId"]),
        createdBy: ConvertService.convertString(json["createdBy"]),
        additionalTaskStatus:
            ConvertService.convertInt(json["additionalTaskStatus"]),
        unitCount: ConvertService.convertInt(json["unitCount"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "description": description,
        "additionalTaskSettingId": additionalTaskSettingId,
        "additionalTaskSettingName": additionalTaskSettingName,
        "startDate": startDate,
        "endDate": endDate,
        "employeeName": employeeName,
        "userId": userId,
        "createdBy": createdBy,
        "additionalTaskStatus": additionalTaskStatus,
        "unitCount": unitCount,
      };

  static List<AdditionalTaskModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<AdditionalTaskModel> pros =
          list.map((data) => AdditionalTaskModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  AdditionalTaskModel copyItem() => AdditionalTaskModel(
      id: id,
      description: description,
      additionalTaskSettingId: additionalTaskSettingId,
      additionalTaskSettingName: additionalTaskSettingName,
      startDate: startDate,
      endDate: endDate,
      employeeName: employeeName,
      userId: userId,
      createdBy: createdBy,
      additionalTaskStatus: additionalTaskStatus,
      unitCount: unitCount);

  List<AdditionalTaskModel> copyItems(List<AdditionalTaskModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }

  static AdditionalTaskModel initData() => AdditionalTaskModel(
        id: "",
        description: "",
        additionalTaskSettingId: "",
        additionalTaskSettingName: "",
        startDate: "",
        endDate: "",
        employeeName: "",
        userId: "",
        createdBy: "",
        additionalTaskStatus: 0,
        unitCount: 0,
      );
}
