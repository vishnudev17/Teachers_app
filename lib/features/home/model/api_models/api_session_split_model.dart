import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class ApiSessionSplitModel {
  String? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiSessionSplitModel({
    this.content = "",
    this.statusCode = 0,
    this.status = 0,
    this.exception = "",
    this.comment = "",
  });

  factory ApiSessionSplitModel.fromJson(Map<String, dynamic> json) =>
      ApiSessionSplitModel(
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

  static List<ApiSessionSplitModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiSessionSplitModel> pros =
          list.map((data) => ApiSessionSplitModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiSessionSplitModel copyItem() => ApiSessionSplitModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiSessionSplitModel> copyItems(List<ApiSessionSplitModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
