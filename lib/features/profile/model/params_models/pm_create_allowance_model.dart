import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmCreateAllowanceModel {
  int allowanceType;
  String description;
  String startDate;
  String endDate;

  PmCreateAllowanceModel({
    required this.allowanceType,
    required this.description,
    required this.startDate,
    required this.endDate,
  });

  factory PmCreateAllowanceModel.fromJson(Map<String, dynamic> json) =>
      PmCreateAllowanceModel(
        allowanceType: ConvertService.convertInt(json["allowanceType"]),
        description: ConvertService.convertString(json["description"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
      );

  Map<String, dynamic> toJson() => {
        "allowanceType": allowanceType,
        "description": description,
        "startDate": startDate,
        "endDate": endDate,
      };

  static List<PmCreateAllowanceModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmCreateAllowanceModel> pros =
          list.map((data) => PmCreateAllowanceModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmCreateAllowanceModel copyItem() => PmCreateAllowanceModel(
        allowanceType: allowanceType,
        description: description,
        startDate: startDate,
        endDate: endDate,
      );

  List<PmCreateAllowanceModel> copyItems(List<PmCreateAllowanceModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
