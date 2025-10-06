import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class PmInsertAdditionalTaskModel {
  //String? id;
  String? description;
  String? additionalTaskSettingId;
  String? additionalTaskSettingName;
  String startDate;
  String endDate;
  int? unitCount;
  // String? userId;

  PmInsertAdditionalTaskModel({
    //  this.id,
    this.description,
    this.additionalTaskSettingId,
    this.additionalTaskSettingName,
    required this.startDate,
    required this.endDate,
    this.unitCount,
    //this.userId,
  });

  factory PmInsertAdditionalTaskModel.fromJson(Map<String, dynamic> json) =>
      PmInsertAdditionalTaskModel(
        //  id: ConvertService.convertString(json["id"]),
        description: ConvertService.convertString(json["description"]),
        additionalTaskSettingId:
            ConvertService.convertString(json["additionalTaskSettingId"]),
        additionalTaskSettingName:
            ConvertService.convertString(json["additionalTaskSettingName"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
        unitCount: ConvertService.convertInt(json["unitCount"]),
        /* userId: ConvertService.convertString(json["userId"]), */
      );

  Map<String, dynamic> toJson() => {
        //"id": id,
        "description": description,
        "additionalTaskSettingId": additionalTaskSettingId,
        "additionalTaskSettingName": additionalTaskSettingName,
        "startDate": startDate,
        "endDate": endDate,
        "unitCount": unitCount,
        // "userId": userId,
      };

  static List<PmInsertAdditionalTaskModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<PmInsertAdditionalTaskModel> pros = list
          .map((data) => PmInsertAdditionalTaskModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  PmInsertAdditionalTaskModel copyItem() => PmInsertAdditionalTaskModel(
      //id: id,
      description: description,
      additionalTaskSettingId: additionalTaskSettingId,
      additionalTaskSettingName: additionalTaskSettingName,
      startDate: startDate,
      endDate: endDate,
      unitCount: unitCount
      //userId: userId,
      );

  List<PmInsertAdditionalTaskModel> copyItems(
      List<PmInsertAdditionalTaskModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
