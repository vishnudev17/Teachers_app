import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmSessionModel {
  String id;
  String? userId;
  String startDate;
  String endDate;

  PmSessionModel({
    required this.id,
    this.userId,
    required this.startDate,
    required this.endDate,
  });

  factory PmSessionModel.fromJson(Map<String, dynamic> json) => PmSessionModel(
        id: ConvertService.convertString(json["id"]),
        userId: ConvertService.convertString(json["userId"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "startDate": startDate,
        "endDate": endDate,
      };

  static List<PmSessionModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmSessionModel> pros =
          list.map((data) => PmSessionModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmSessionModel copyItem() => PmSessionModel(
        id: id,
        userId: userId,
        startDate: startDate,
        endDate: endDate,
      );

  List<PmSessionModel> copyItems(List<PmSessionModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
