import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/contact_details_model.dart';

class ApiGetContactDetailsModel {
  ContactDetailsModel? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetContactDetailsModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetContactDetailsModel.fromJson(Map<String, dynamic> json) =>
      ApiGetContactDetailsModel(
        content: json["content"] != null
            ? ContactDetailsModel.fromJson(json["content"])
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

  static List<ApiGetContactDetailsModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetContactDetailsModel> pros =
          list.map((data) => ApiGetContactDetailsModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetContactDetailsModel copyItem() => ApiGetContactDetailsModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetContactDetailsModel> copyItems(
      List<ApiGetContactDetailsModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
