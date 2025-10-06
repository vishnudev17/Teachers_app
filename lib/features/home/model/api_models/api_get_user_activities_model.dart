import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/user_activities_model.dart';

class ApiGetUserActivitiesModel {
  UserActivitiesModel? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetUserActivitiesModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetUserActivitiesModel.fromJson(Map<String, dynamic> json) =>
      ApiGetUserActivitiesModel(
        content: json["content"] != null
            ? UserActivitiesModel.fromJson(json["content"])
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

  static List<ApiGetUserActivitiesModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetUserActivitiesModel> pros =
          list.map((data) => ApiGetUserActivitiesModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetUserActivitiesModel copyItem() => ApiGetUserActivitiesModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetUserActivitiesModel> copyItems(
      List<ApiGetUserActivitiesModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
