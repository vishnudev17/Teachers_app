import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/models/time_table_model.dart';

class ApiGetTimeTableModel {
  List<TimeTableModel>? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetTimeTableModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetTimeTableModel.fromJson(Map<String, dynamic> json) =>
      ApiGetTimeTableModel(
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

  static List<ApiGetTimeTableModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetTimeTableModel> pros =
          list.map((data) => ApiGetTimeTableModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetTimeTableModel copyItem() => ApiGetTimeTableModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetTimeTableModel> copyItems(List<ApiGetTimeTableModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
