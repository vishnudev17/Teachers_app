import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class RemunerationBillsModel {
  num? grossAmount;
  num? deductableAmount;
  num? netPayable;
  int? month;
  int? year;
  String? downloadLink;
  String? createdDate, billId;

  RemunerationBillsModel(
      {this.grossAmount,
      this.deductableAmount,
      this.netPayable,
      this.month,
      this.year,
      this.downloadLink,
      this.createdDate,
      this.billId});

  factory RemunerationBillsModel.fromJson(Map<String, dynamic> json) =>
      RemunerationBillsModel(
        billId: json['billId'],
        grossAmount: ConvertService.convertNum(json["grossAmount"]),
        deductableAmount: ConvertService.convertNum(json["deductableAmount"]),
        netPayable: ConvertService.convertNum(json["netPayable"]),
        month: ConvertService.convertInt(json["month"]),
        year: ConvertService.convertInt(json["year"]),
        downloadLink: ConvertService.convertString(json["downloadLink"]),
        createdDate: ConvertService.convertString(json["createdDate"]),
      );

  Map<String, dynamic> toJson() => {
        "grossAmount": grossAmount,
        "deductableAmount": deductableAmount,
        "netPayable": netPayable,
        "month": month,
        "year": year,
        "downloadLink": downloadLink,
        "createdDate": createdDate,
        "billId": billId
      };

  static List<RemunerationBillsModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<RemunerationBillsModel> pros =
          list.map((data) => RemunerationBillsModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  RemunerationBillsModel copyItem() => RemunerationBillsModel(
        grossAmount: grossAmount,
        deductableAmount: deductableAmount,
        netPayable: netPayable,
        month: month,
        year: year,
        downloadLink: downloadLink,
        createdDate: createdDate,
      );

  List<RemunerationBillsModel> copyItems(List<RemunerationBillsModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
