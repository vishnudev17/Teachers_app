import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_type_model.dart';

class ApiGetAllAdditionalTaskModel {
  List<AdditionalTaskTypeModel>? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetAllAdditionalTaskModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetAllAdditionalTaskModel.fromJson(Map<String, dynamic> json) =>
      ApiGetAllAdditionalTaskModel(
        content: AdditionalTaskTypeModel.parseItems(json["content"]),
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

  static List<ApiGetAllAdditionalTaskModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetAllAdditionalTaskModel> pros = list
          .map((data) => ApiGetAllAdditionalTaskModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetAllAdditionalTaskModel copyItem() => ApiGetAllAdditionalTaskModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetAllAdditionalTaskModel> copyItems(
      List<ApiGetAllAdditionalTaskModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
