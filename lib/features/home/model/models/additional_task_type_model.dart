import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class AdditionalTaskTypeModel {
  String? id;
  String? name;
  num? remuneration;
  int? unitType;
  int? unitCount;
  num? value;

  AdditionalTaskTypeModel({
    this.id = "",
    this.name = "",
    this.remuneration = 0,
    this.unitType = 0,
    this.unitCount = 0,
    this.value = 0,
  });

  factory AdditionalTaskTypeModel.fromJson(Map<String, dynamic> json) =>
      AdditionalTaskTypeModel(
        id: ConvertService.convertString(json["id"]),
        name: ConvertService.convertString(json["name"]),
        remuneration: ConvertService.convertNum(json["remuneration"]),
        unitType: ConvertService.convertInt(json["unitType"]),
        unitCount: ConvertService.convertInt(json["unitCount"]),
        value: ConvertService.convertNum(json["value"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "remuneration": remuneration,
        "unitType": unitType,
        "unitCount": unitCount,
        "value": value,
      };

  static List<AdditionalTaskTypeModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<AdditionalTaskTypeModel> pros =
          list.map((data) => AdditionalTaskTypeModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  AdditionalTaskTypeModel copyItem() => AdditionalTaskTypeModel(
        id: id,
        name: name,
        remuneration: remuneration,
        unitType: unitType,
        unitCount: unitCount,
        value: value,
      );

  List<AdditionalTaskTypeModel> copyItems(List<AdditionalTaskTypeModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
