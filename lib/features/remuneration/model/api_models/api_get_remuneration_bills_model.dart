import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/model/models/remuneration_bills_model.dart';

class ApiGetRemunerationBillsModel {
  List<RemunerationBillsModel>? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetRemunerationBillsModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetRemunerationBillsModel.fromJson(Map<String, dynamic> json) =>
      ApiGetRemunerationBillsModel(
        content: RemunerationBillsModel.parseItems(json["content"]),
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

  static List<ApiGetRemunerationBillsModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetRemunerationBillsModel> pros = list
          .map((data) => ApiGetRemunerationBillsModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetRemunerationBillsModel copyItem() => ApiGetRemunerationBillsModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetRemunerationBillsModel> copyItems(
      List<ApiGetRemunerationBillsModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
