import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmConfirmationFromFacultyModel {
  String? batchId;
  String? userId;
  int? batchStatus;

  PmConfirmationFromFacultyModel({
    this.batchId = "",
    this.userId = "",
    this.batchStatus = 0,
  });

  factory PmConfirmationFromFacultyModel.fromJson(Map<String, dynamic> json) =>
      PmConfirmationFromFacultyModel(
        batchId: ConvertService.convertString(json["batchId"]),
        userId: ConvertService.convertString(json["userId"]),
        batchStatus: ConvertService.convertInt(json["batchStatus"]),
      );

  Map<String, dynamic> toJson() => {
        "batchId": batchId,
        "userId": userId,
        "batchStatus": batchStatus,
      };

  static List<PmConfirmationFromFacultyModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmConfirmationFromFacultyModel> pros = list
          .map((data) => PmConfirmationFromFacultyModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmConfirmationFromFacultyModel copyItem() => PmConfirmationFromFacultyModel(
        batchId: batchId,
        userId: userId,
        batchStatus: batchStatus,
      );

  List<PmConfirmationFromFacultyModel> copyItems(
      List<PmConfirmationFromFacultyModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
