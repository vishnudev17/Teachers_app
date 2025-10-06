import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmDeleteAdditionalTaskModel {
  String? id;

  PmDeleteAdditionalTaskModel({
    this.id = "",
  });

  factory PmDeleteAdditionalTaskModel.fromJson(Map<String, dynamic> json) =>
      PmDeleteAdditionalTaskModel(
        id: ConvertService.convertString(json["id"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };

  static List<PmDeleteAdditionalTaskModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmDeleteAdditionalTaskModel> pros = list
          .map((data) => PmDeleteAdditionalTaskModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmDeleteAdditionalTaskModel copyItem() => PmDeleteAdditionalTaskModel(
        id: id,
      );

  List<PmDeleteAdditionalTaskModel> copyItems(
      List<PmDeleteAdditionalTaskModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
