import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmGetAllowanceModel {
  int index;
  int count;

  PmGetAllowanceModel({
    required this.index,
    required this.count,
  });

  factory PmGetAllowanceModel.fromJson(Map<String, dynamic> json) =>
      PmGetAllowanceModel(
        index: ConvertService.convertInt(json["index"]),
        count: ConvertService.convertInt(json["count"]),
      );

  Map<String, dynamic> toJson() => {
        "index": index,
        "count": count,
      };

  static List<PmGetAllowanceModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmGetAllowanceModel> pros =
          list.map((data) => PmGetAllowanceModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmGetAllowanceModel copyItem() => PmGetAllowanceModel(
        index: index,
        count: count,
      );

  List<PmGetAllowanceModel> copyItems(List<PmGetAllowanceModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
