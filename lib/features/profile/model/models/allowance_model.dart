import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class AllowanceModel {
  String? id;
  String? userId;
  String? description;
  String? startDate;
  String? endDate;
  int? status;
  int? allowance;
  String? allowanceSettingsId;
  int? allowanceType;

  AllowanceModel({
    this.id,
    this.userId,
    this.description,
    this.startDate,
    this.endDate,
    this.status,
    this.allowance,
    this.allowanceSettingsId,
    this.allowanceType,
  });

  factory AllowanceModel.fromJson(Map<String, dynamic> json) => AllowanceModel(
        id: ConvertService.convertString(json["id"]),
        userId: ConvertService.convertString(json["userId"]),
        description: ConvertService.convertString(json["description"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
        status: ConvertService.convertInt(json["status"]),
        allowance: ConvertService.convertInt(json["allowance"]),
        allowanceSettingsId:
            ConvertService.convertString(json["allowanceSettingsId"]),
        allowanceType: ConvertService.convertInt(json["allowanceType"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "description": description,
        "startDate": startDate,
        "endDate": endDate,
        "status": status,
        "allowance": allowance,
        "allowanceSettingsId": allowanceSettingsId,
        "allowanceType": allowanceType,
      };

  static List<AllowanceModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<AllowanceModel> pros =
          list.map((data) => AllowanceModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  AllowanceModel copyItem() => AllowanceModel(
        id: id,
        userId: userId,
        description: description,
        startDate: startDate,
        endDate: endDate,
        status: status,
        allowance: allowance,
        allowanceSettingsId: allowanceSettingsId,
        allowanceType: allowanceType,
      );

  List<AllowanceModel> copyItems(List<AllowanceModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
