import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class AcknowledgementBatchModel {
  String? id;
  String? batchName;
  String? centerId;
  String? courseTypeId;
  String? courseLevelId;
  String? coursePlanId;
  String? noOfLessons;
  String? batchSessionId;
  String? classRoomId;
  int? noOfStudent;
  String? teacherId;
  bool? isOffline;
  String? startDate;
  String? endDate;
  int? status;

  AcknowledgementBatchModel({
    this.id,
    this.batchName,
    this.centerId,
    this.courseTypeId,
    this.courseLevelId,
    this.coursePlanId,
    this.noOfLessons,
    this.batchSessionId,
    this.classRoomId,
    this.noOfStudent,
    this.teacherId,
    this.isOffline,
    this.startDate,
    this.endDate,
    this.status,
  });

  factory AcknowledgementBatchModel.fromJson(Map<String, dynamic> json) =>
      AcknowledgementBatchModel(
        id: ConvertService.convertString(json["id"]),
        batchName: ConvertService.convertString(json["batchName"]),
        centerId: ConvertService.convertString(json["centerId"]),
        courseTypeId: ConvertService.convertString(json["courseTypeId"]),
        courseLevelId: ConvertService.convertString(json["courseLevelId"]),
        coursePlanId: ConvertService.convertString(json["coursePlanId"]),
        noOfLessons: ConvertService.convertString(json["noOfLessons"]),
        batchSessionId: ConvertService.convertString(json["batchSessionId"]),
        classRoomId: ConvertService.convertString(json["classRoomId"]),
        noOfStudent: ConvertService.convertInt(json["noOfStudent"]),
        teacherId: ConvertService.convertString(json["teacherId"]),
        isOffline: ConvertService.convertBool(json["isOffline"]),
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
        "coursePlanId": coursePlanId,
        "noOfLessons": noOfLessons,
        "batchSessionId": batchSessionId,
        "classRoomId": classRoomId,
        "noOfStudent": noOfStudent,
        "teacherId": teacherId,
        "isOffline": isOffline,
        "startDate": startDate,
        "endDate": endDate,
        "status": status,
      };

  static List<AcknowledgementBatchModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<AcknowledgementBatchModel> pros =
          list.map((data) => AcknowledgementBatchModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  AcknowledgementBatchModel copyItem() => AcknowledgementBatchModel(
        id: id,
        batchName: batchName,
        centerId: centerId,
        courseTypeId: courseTypeId,
        courseLevelId: courseLevelId,
        coursePlanId: coursePlanId,
        noOfLessons: noOfLessons,
        batchSessionId: batchSessionId,
        classRoomId: classRoomId,
        noOfStudent: noOfStudent,
        teacherId: teacherId,
        isOffline: isOffline,
        startDate: startDate,
        endDate: endDate,
        status: status,
      );

  List<AcknowledgementBatchModel> copyItems(
      List<AcknowledgementBatchModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
