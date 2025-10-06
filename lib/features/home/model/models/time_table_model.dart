import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class TimeTableModel {
  String? id;
  String? teacherId;
  String? teacher;
  String? email;
  String? phoneNumber;
  String? startDate;
  String? endDate;
  String? batchId;
  String? centerId;
  String? centerName;
  String? classRoomId;
  String? classRoomName;
  String? isRegular;
  String? courseType;
  String? courseTypeId;
  String? courseLevel;
  String? courseLevelId;
  int? status;

  TimeTableModel({
    this.id,
    this.teacherId,
    this.teacher,
    this.email,
    this.phoneNumber,
    this.startDate,
    this.endDate,
    this.batchId,
    this.centerId,
    this.centerName,
    this.classRoomId,
    this.classRoomName,
    this.isRegular,
    this.courseType,
    this.courseTypeId,
    this.courseLevel,
    this.courseLevelId,
    this.status,
  });

  factory TimeTableModel.fromJson(Map<String, dynamic> json) => TimeTableModel(
        id: ConvertService.convertString(json["id"]),
        teacherId: ConvertService.convertString(json["teacherId"]),
        teacher: ConvertService.convertString(json["teacher"]),
        email: ConvertService.convertString(json["email"]),
        phoneNumber: ConvertService.convertString(json["phoneNumber"]),
        startDate: ConvertService.convertString(json["startDate"]),
        endDate: ConvertService.convertString(json["endDate"]),
        batchId: ConvertService.convertString(json["batchId"]),
        centerId: ConvertService.convertString(json["centerId"]),
        centerName: ConvertService.convertString(json["centerName"]),
        classRoomId: ConvertService.convertString(json["classRoomId"]),
        classRoomName: ConvertService.convertString(json["classRoomName"]),
        isRegular: ConvertService.convertString(json["isRegular"]),
        courseType: ConvertService.convertString(json["courseType"]),
        courseTypeId: ConvertService.convertString(json["courseTypeId"]),
        courseLevel: ConvertService.convertString(json["courseLevel"]),
        courseLevelId: ConvertService.convertString(json["courseLevelId"]),
        status: ConvertService.convertInt(json["status"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "teacherId": teacherId,
        "teacher": teacher,
        "email": email,
        "phoneNumber": phoneNumber,
        "startDate": startDate,
        "endDate": endDate,
        "batchId": batchId,
        "centerId": centerId,
        "centerName": centerName,
        "classRoomId": classRoomId,
        "classRoomName": classRoomName,
        "isRegular": isRegular,
        "courseType": courseType,
        "courseTypeId": courseTypeId,
        "courseLevel": courseLevel,
        "courseLevelId": courseLevelId,
        "status": status,
      };

  static List<TimeTableModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<TimeTableModel> pros =
          list.map((data) => TimeTableModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  TimeTableModel copyItem() => TimeTableModel(
        id: id,
        teacherId: teacherId,
        teacher: teacher,
        email: email,
        phoneNumber: phoneNumber,
        startDate: startDate,
        endDate: endDate,
        batchId: batchId,
        centerId: centerId,
        centerName: centerName,
        classRoomId: classRoomId,
        classRoomName: classRoomName,
        isRegular: isRegular,
        courseType: courseType,
        courseTypeId: courseTypeId,
        courseLevel: courseLevel,
        courseLevelId: courseLevelId,
        status: status,
      );

  List<TimeTableModel> copyItems(List<TimeTableModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
