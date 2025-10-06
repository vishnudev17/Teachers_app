import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_model.dart';

class ApiGetAllowancePaginatedModel {
  List<AllowanceModel>? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetAllowancePaginatedModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetAllowancePaginatedModel.fromJson(Map<String, dynamic> json) =>
      ApiGetAllowancePaginatedModel(
        content: AllowanceModel.parseItems(json["content"]),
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

  static List<ApiGetAllowancePaginatedModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetAllowancePaginatedModel> pros = list
          .map((data) => ApiGetAllowancePaginatedModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetAllowancePaginatedModel copyItem() => ApiGetAllowancePaginatedModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetAllowancePaginatedModel> copyItems(
      List<ApiGetAllowancePaginatedModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
