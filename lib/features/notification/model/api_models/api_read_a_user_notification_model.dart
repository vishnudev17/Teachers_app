import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class ApiReadAUserNotificationModel {
  String? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiReadAUserNotificationModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiReadAUserNotificationModel.fromJson(Map<String, dynamic> json) =>
      ApiReadAUserNotificationModel(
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

  static List<ApiReadAUserNotificationModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiReadAUserNotificationModel> pros = list
          .map((data) => ApiReadAUserNotificationModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiReadAUserNotificationModel copyItem() => ApiReadAUserNotificationModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiReadAUserNotificationModel> copyItems(
      List<ApiReadAUserNotificationModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
