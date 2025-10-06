import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/faculty_model.dart';

class ApiGetAvailableTeachersModel {
  List<FacultyModel>? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetAvailableTeachersModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetAvailableTeachersModel.fromJson(Map<String, dynamic> json) =>
      ApiGetAvailableTeachersModel(
        content: FacultyModel.parseItems(json["content"]),
        statusCode: ConvertService.convertInt(json["statusCode"]),
        status: ConvertService.convertInt(json["status"]),
        exception: ConvertService.convertString(json["exception"]),
        comment: ConvertService.convertString(json["comment"]),
      );

  Map<String, dynamic> toJson() => {
        "content": content,
        "statusCode": statusCode,
        "status": status,
        "exception": exception,
        "comment": comment,
      };

  static List<ApiGetAvailableTeachersModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetAvailableTeachersModel> pros = list
          .map((data) => ApiGetAvailableTeachersModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetAvailableTeachersModel copyItem() => ApiGetAvailableTeachersModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetAvailableTeachersModel> copyItems(
      List<ApiGetAvailableTeachersModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
