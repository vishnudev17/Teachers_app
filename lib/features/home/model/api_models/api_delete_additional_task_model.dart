import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class ApiDeleteAdditionalTaskModel {
  String? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiDeleteAdditionalTaskModel({
    this.content = "",
    this.statusCode = 0,
    this.status = 0,
    this.exception = "",
    this.comment = "",
  });

  factory ApiDeleteAdditionalTaskModel.fromJson(Map<String, dynamic> json) =>
      ApiDeleteAdditionalTaskModel(
        content: ConvertService.convertString(json["content"]),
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

  static List<ApiDeleteAdditionalTaskModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiDeleteAdditionalTaskModel> pros = list
          .map((data) => ApiDeleteAdditionalTaskModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiDeleteAdditionalTaskModel copyItem() => ApiDeleteAdditionalTaskModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiDeleteAdditionalTaskModel> copyItems(
      List<ApiDeleteAdditionalTaskModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
