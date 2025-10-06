import 'package:goethe_teachers_mobile_app/core/convert_service.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/web_site_static_texts_model.dart';

class ApiGetAllWebsiteStaticTextsModel {
  List<WebsiteStaticTextsModel>? content;
  int? statusCode;
  int? status;
  String? exception;
  String? comment;

  ApiGetAllWebsiteStaticTextsModel({
    this.content,
    this.statusCode,
    this.status,
    this.exception,
    this.comment,
  });

  factory ApiGetAllWebsiteStaticTextsModel.fromJson(
          Map<String, dynamic> json) =>
      ApiGetAllWebsiteStaticTextsModel(
        content: WebsiteStaticTextsModel.parseItems(json["content"]),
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

  static List<ApiGetAllWebsiteStaticTextsModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ApiGetAllWebsiteStaticTextsModel> pros = list
          .map((data) => ApiGetAllWebsiteStaticTextsModel.fromJson(data))
          .toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ApiGetAllWebsiteStaticTextsModel copyItem() =>
      ApiGetAllWebsiteStaticTextsModel(
        content: content,
        statusCode: statusCode,
        status: status,
        exception: exception,
        comment: comment,
      );

  List<ApiGetAllWebsiteStaticTextsModel> copyItems(
      List<ApiGetAllWebsiteStaticTextsModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
