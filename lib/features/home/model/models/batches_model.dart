import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class BatchesModel {
  String? id;
  String? batchName;
  String? centerId;
  String? courseTypeId;
  String? courseLevelId;
  String? noOfLessons;
  String? batchSessionId;
  String? classRoomId;
  int? noOfStudent;
  String? teacherId;
  String? startDate;
  String? endDate;
  int? status;

  BatchesModel({
    this.id,
    this.batchName,
    this.centerId,
    this.courseTypeId,
    this.courseLevelId,
    this.noOfLessons,
    this.batchSessionId,
    this.classRoomId,
    this.noOfStudent,
    this.teacherId,
    this.startDate,
    this.endDate,
    this.status,
  });

  factory BatchesModel.fromJson(Map<String, dynamic> json) => BatchesModel(
        id: ConvertService.convertString(json["id"]),
        batchName: ConvertService.convertString(json["batchName"]),
        centerId: ConvertService.convertString(json["centerId"]),
        courseTypeId: ConvertService.convertString(json["courseTypeId"]),
        courseLevelId: ConvertService.convertString(json["courseLevelId"]),
        noOfLessons: ConvertService.convertString(json["noOfLessons"]),
        batchSessionId: ConvertService.convertString(json["batchSessionId"]),
        classRoomId: ConvertService.convertString(json["classRoomId"]),
        noOfStudent: ConvertService.convertInt(json["noOfStudent"]),
        teacherId: ConvertService.convertString(json["teacherId"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
        status: ConvertService.convertInt(json["status"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "batchName": batchName,
        "centerId": centerId,
        "courseTypeId": courseTypeId,
        "courseLevelId": courseLevelId,
        "noOfLessons": noOfLessons,
        "batchSessionId": batchSessionId,
        "classRoomId": classRoomId,
        "noOfStudent": noOfStudent,
        "teacherId": teacherId,
        "startDate": startDate,
        "endDate": endDate,
        "status": status,
      };

  static List<BatchesModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<BatchesModel> pros =
          list.map((data) => BatchesModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  BatchesModel copyItem() => BatchesModel(
        id: id,
        batchName: batchName,
        centerId: centerId,
        courseTypeId: courseTypeId,
        courseLevelId: courseLevelId,
        noOfLessons: noOfLessons,
        batchSessionId: batchSessionId,
        classRoomId: classRoomId,
        noOfStudent: noOfStudent,
        teacherId: teacherId,
        startDate: startDate,
        endDate: endDate,
        status: status,
      );

  List<BatchesModel> copyItems(List<BatchesModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
