import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/allowance_model.dart';

class ApiInsertAllowanceModel {
  AllowanceModel? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiInsertAllowanceModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiInsertAllowanceModel.fromJson(Map<String, dynamic> json) =>
      ApiInsertAllowanceModel(
        content: json["content"] != null
            ? AllowanceModel.fromJson(json["content"])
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

  static List<ApiInsertAllowanceModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiInsertAllowanceModel> pros =
          list.map((data) => ApiInsertAllowanceModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiInsertAllowanceModel copyItem() => ApiInsertAllowanceModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiInsertAllowanceModel> copyItems(List<ApiInsertAllowanceModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
