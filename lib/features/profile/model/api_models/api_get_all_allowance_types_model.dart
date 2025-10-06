import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_types_model.dart';

class ApiGetAllAllowanceTypesModel {
  List<AllowanceTypesModel>? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetAllAllowanceTypesModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetAllAllowanceTypesModel.fromJson(Map<String, dynamic> json) =>
      ApiGetAllAllowanceTypesModel(
        content: AllowanceTypesModel.parseItems(json["content"]),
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

  static List<ApiGetAllAllowanceTypesModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetAllAllowanceTypesModel> pros = list
          .map((data) => ApiGetAllAllowanceTypesModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetAllAllowanceTypesModel copyItem() => ApiGetAllAllowanceTypesModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetAllAllowanceTypesModel> copyItems(
      List<ApiGetAllAllowanceTypesModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
