import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/notification/model/models/acknowledgement_batch_model.dart';

class ApiConfirmationFromFacultyModel {
  AcknowledgementBatchModel? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiConfirmationFromFacultyModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiConfirmationFromFacultyModel.fromJson(Map<String, dynamic> json) =>
      ApiConfirmationFromFacultyModel(
        content: json["content"] != null
            ? AcknowledgementBatchModel.fromJson(json["content"])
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

  static List<ApiConfirmationFromFacultyModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiConfirmationFromFacultyModel> pros = list
          .map((data) => ApiConfirmationFromFacultyModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiConfirmationFromFacultyModel copyItem() => ApiConfirmationFromFacultyModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiConfirmationFromFacultyModel> copyItems(
      List<ApiConfirmationFromFacultyModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
