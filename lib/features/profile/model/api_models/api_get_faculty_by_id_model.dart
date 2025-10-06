import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/faculty_model.dart';

class ApiGetFacultyByIdModel {
  FacultyModel? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetFacultyByIdModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetFacultyByIdModel.fromJson(Map<String, dynamic> json) =>
      ApiGetFacultyByIdModel(
        content: json["content"] != null
            ? FacultyModel.fromJson(json["content"])
            : null,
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

  static List<ApiGetFacultyByIdModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetFacultyByIdModel> pros =
          list.map((data) => ApiGetFacultyByIdModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetFacultyByIdModel copyItem() => ApiGetFacultyByIdModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetFacultyByIdModel> copyItems(List<ApiGetFacultyByIdModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
