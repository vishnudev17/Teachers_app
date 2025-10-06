import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmGetBatchTimeTableModel {
  String? firstId;
  String? secondId;

  PmGetBatchTimeTableModel({
    this.firstId = "",
    this.secondId = "",
  });

  factory PmGetBatchTimeTableModel.fromJson(Map<String, dynamic> json) =>
      PmGetBatchTimeTableModel(
        firstId: ConvertService.convertString(json["firstId"]),
        secondId: ConvertService.convertString(json["secondId"]),
      );

  Map<String, dynamic> toJson() => {
        "firstId": firstId,
        "secondId": secondId,
      };

  static List<PmGetBatchTimeTableModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmGetBatchTimeTableModel> pros =
          list.map((data) => PmGetBatchTimeTableModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmGetBatchTimeTableModel copyItem() => PmGetBatchTimeTableModel(
        firstId: firstId,
        secondId: secondId,
      );

  List<PmGetBatchTimeTableModel> copyItems(
      List<PmGetBatchTimeTableModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
