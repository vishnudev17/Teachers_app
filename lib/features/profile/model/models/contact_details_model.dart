import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class ContactDetailsModel {
  String? contactNumber;
  String? contantEmail;
  String? contantAddress;

  ContactDetailsModel({
    this.contactNumber = "",
    this.contantEmail = "",
    this.contantAddress = "",
  });

  factory ContactDetailsModel.fromJson(Map<String, dynamic> json) =>
      ContactDetailsModel(
        contactNumber: ConvertService.convertString(json["contactNumber"]),
        contantEmail: ConvertService.convertString(json["contantEmail"]),
        contantAddress: ConvertService.convertString(json["contantAddress"]),
      );

  Map<String, dynamic> toJson() => {
        "contactNumber": contactNumber,
        "contantEmail": contantEmail,
        "contantAddress": contantAddress,
      };

  static List<ContactDetailsModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<ContactDetailsModel> pros =
          list.map((data) => ContactDetailsModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  ContactDetailsModel copyItem() => ContactDetailsModel(
        contactNumber: contactNumber,
        contantEmail: contantEmail,
        contantAddress: contantAddress,
      );

  List<ContactDetailsModel> copyItems(List<ContactDetailsModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
