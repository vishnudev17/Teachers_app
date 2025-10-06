import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class WebsiteStaticTextsModel {
  String? id;
  int? staticTextType;
  String? title;
  String? subTitle;
  String? content;

  WebsiteStaticTextsModel({
    this.id,
    this.staticTextType,
    this.title,
    this.subTitle,
    this.content,
  });

  factory WebsiteStaticTextsModel.fromJson(Map<String, dynamic> json) =>
      WebsiteStaticTextsModel(
        id: ConvertService.convertString(json["id"]),
        staticTextType: ConvertService.convertInt(json["staticTextType"]),
        title: ConvertService.convertString(json["title"]),
        subTitle: ConvertService.convertString(json["subTitle"]),
        content: ConvertService.convertString(json["content"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "staticTextType": staticTextType,
        "title": title,
        "subTitle": subTitle,
        "content": content,
      };

  static List<WebsiteStaticTextsModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<WebsiteStaticTextsModel> pros =
          list.map((data) => WebsiteStaticTextsModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  WebsiteStaticTextsModel copyItem() => WebsiteStaticTextsModel(
        id: id,
        staticTextType: staticTextType,
        title: title,
        subTitle: subTitle,
        content: content,
      );

  List<WebsiteStaticTextsModel> copyItems(List<WebsiteStaticTextsModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
