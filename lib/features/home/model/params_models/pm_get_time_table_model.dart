import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmGetTimeTableModel {
  String? id;
  String? startDate;
  String? endDate;

  PmGetTimeTableModel({
    this.id = "",
    this.startDate = "",
    this.endDate = "",
  });

  factory PmGetTimeTableModel.fromJson(Map<String, dynamic> json) =>
      PmGetTimeTableModel(
        id: ConvertService.convertString(json["id"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "startDate": startDate,
        "endDate": endDate,
      };

  static List<PmGetTimeTableModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmGetTimeTableModel> pros =
          list.map((data) => PmGetTimeTableModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmGetTimeTableModel copyItem() => PmGetTimeTableModel(
        id: id,
        startDate: startDate,
        endDate: endDate,
      );

  List<PmGetTimeTableModel> copyItems(List<PmGetTimeTableModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
