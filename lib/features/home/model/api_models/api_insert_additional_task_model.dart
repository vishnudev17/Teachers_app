import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/additional_task_model.dart';

class ApiInsertAdditionalTaskModel {
  AdditionalTaskModel? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiInsertAdditionalTaskModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiInsertAdditionalTaskModel.fromJson(Map<String, dynamic> json) =>
      ApiInsertAdditionalTaskModel(
        content: json["content"] != null
            ? AdditionalTaskModel.fromJson(json["content"])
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

  static List<ApiInsertAdditionalTaskModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiInsertAdditionalTaskModel> pros = list
          .map((data) => ApiInsertAdditionalTaskModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiInsertAdditionalTaskModel copyItem() => ApiInsertAdditionalTaskModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiInsertAdditionalTaskModel> copyItems(
      List<ApiInsertAdditionalTaskModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
