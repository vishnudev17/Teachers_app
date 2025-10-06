import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';

class ApiGetBatchTimeTableModel {
  List<TimeTableModel>? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetBatchTimeTableModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetBatchTimeTableModel.fromJson(Map<String, dynamic> json) =>
      ApiGetBatchTimeTableModel(
        content: TimeTableModel.parseItems(json["content"]),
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

  static List<ApiGetBatchTimeTableModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetBatchTimeTableModel> pros =
          list.map((data) => ApiGetBatchTimeTableModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetBatchTimeTableModel copyItem() => ApiGetBatchTimeTableModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetBatchTimeTableModel> copyItems(
      List<ApiGetBatchTimeTableModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
