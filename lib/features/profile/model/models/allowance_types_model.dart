import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class AllowanceTypesModel {
  String? key;
  int? value;

  AllowanceTypesModel({
    this.key = "",
    this.value = 0,
  });

  factory AllowanceTypesModel.fromJson(Map<String, dynamic> json) =>
      AllowanceTypesModel(
        key: ConvertService.convertString(json["key"]),
        value: ConvertService.convertInt(json["value"]),
      );

  Map<String, dynamic> toJson() => {
        "key": key,
        "value": value,
      };

  static List<AllowanceTypesModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<AllowanceTypesModel> pros =
          list.map((data) => AllowanceTypesModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  AllowanceTypesModel copyItem() => AllowanceTypesModel(
        key: key,
        value: value,
      );

  List<AllowanceTypesModel> copyItems(List<AllowanceTypesModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
