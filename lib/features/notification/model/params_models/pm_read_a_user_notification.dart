import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmReadAUserNotificationModel {
  String? id;

  PmReadAUserNotificationModel({
    this.id = "",
  });

  factory PmReadAUserNotificationModel.fromJson(Map<String, dynamic> json) =>
      PmReadAUserNotificationModel(
        id: ConvertService.convertString(json["id"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };

  static List<PmReadAUserNotificationModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmReadAUserNotificationModel> pros = list
          .map((data) => PmReadAUserNotificationModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmReadAUserNotificationModel copyItem() => PmReadAUserNotificationModel(
        id: id,
      );

  List<PmReadAUserNotificationModel> copyItems(
      List<PmReadAUserNotificationModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
