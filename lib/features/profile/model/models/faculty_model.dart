import 'package:goethe_teachers_mobile_app/core/convert_service.dart';

class FacultyModel {
  String? id;
  String? centerId;
  String? centerName;
  String? firstName;
  String? lastName;
  int? userType;
  int? userGender;
  String? dob;
  String? phoneNumber;
  String? email;
  String? address;
  String? qualification;
  String? experience;
  int? remuneration;
  bool? isPartime;
  String? bloodGroup;
  String? idDocumentType;
  String? idDocumentTypeName;
  String? idDocumentNumber;
  String? employeeCode;
  String? panNumber;
  String? bankName;
  String? bankBranch;
  String? accountNumber;
  String? ifsc;
  String? profileImageUrl;
  String? idProofImageUrl;
  String? panImageUrl;
  String? bankPassbookImageUrl;

  FacultyModel({
    this.id = "",
    this.centerId = "",
    this.centerName = "",
    this.firstName = "",
    this.lastName = "",
    this.userType = 0,
    this.userGender = 0,
    this.dob = "",
    this.phoneNumber = "",
    this.email = "",
    this.address = "",
    this.qualification = "",
    this.experience = "",
    this.remuneration = 0,
    this.isPartime = false,
    this.bloodGroup = "",
    this.idDocumentType = "",
    this.idDocumentTypeName = "",
    this.idDocumentNumber = "",
    this.employeeCode = "",
    this.panNumber = "",
    this.bankName = "",
    this.bankBranch = "",
    this.accountNumber = "",
    this.ifsc = "",
    this.profileImageUrl = "",
    this.idProofImageUrl = "",
    this.panImageUrl = "",
    this.bankPassbookImageUrl = "",
  });

  factory FacultyModel.fromJson(Map<String, dynamic> json) => FacultyModel(
        id: ConvertService.convertString(json["id"]),
        centerId: ConvertService.convertString(json["centerId"]),
        centerName: ConvertService.convertString(json["centerName"]),
        firstName: ConvertService.convertString(json["firstName"]),
        lastName: ConvertService.convertString(json["lastName"]),
        userType: ConvertService.convertInt(json["userType"]),
        userGender: ConvertService.convertInt(json["userGender"]),
        dob: ConvertService.convertString(json["dob"]),
        phoneNumber: ConvertService.convertString(json["phoneNumber"]),
        email: ConvertService.convertString(json["email"]),
        address: ConvertService.convertString(json["address"]),
        qualification: ConvertService.convertString(json["qualification"]),
        experience: ConvertService.convertString(json["experience"]),
        remuneration: ConvertService.convertInt(json["remuneration"]),
        isPartime: ConvertService.convertBool(json["isPartime"]),
        bloodGroup: ConvertService.convertString(json["bloodGroup"]),
        idDocumentType: ConvertService.convertString(json["idDocumentType"]),
        idDocumentTypeName:
            ConvertService.convertString(json["idDocumentTypeName"]),
        idDocumentNumber:
            ConvertService.convertString(json["idDocumentNumber"]),
        employeeCode: ConvertService.convertString(json["employeeCode"]),
        panNumber: ConvertService.convertString(json["panNumber"]),
        bankName: ConvertService.convertString(json["bankName"]),
        bankBranch: ConvertService.convertString(json["bankBranch"]),
        accountNumber: ConvertService.convertString(json["accountNumber"]),
        ifsc: ConvertService.convertString(json["ifsc"]),
        profileImageUrl: ConvertService.convertString(json["profileImageUrl"]),
        idProofImageUrl: ConvertService.convertString(json["idProofImageUrl"]),
        panImageUrl: ConvertService.convertString(json["panImageUrl"]),
        bankPassbookImageUrl:
            ConvertService.convertString(json["bankPassbookImageUrl"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "centerId": centerId,
        "centerName": centerName,
        "firstName": firstName,
        "lastName": lastName,
        "userType": userType,
        "userGender": userGender,
        "dob": dob,
        "phoneNumber": phoneNumber,
        "email": email,
        "address": address,
        "qualification": qualification,
        "experience": experience,
        "remuneration": remuneration,
        "isPartime": isPartime,
        "bloodGroup": bloodGroup,
        "idDocumentType": idDocumentType,
        "idDocumentTypeName": idDocumentTypeName,
        "idDocumentNumber": idDocumentNumber,
        "employeeCode": employeeCode,
        "panNumber": panNumber,
        "bankName": bankName,
        "bankBranch": bankBranch,
        "accountNumber": accountNumber,
        "ifsc": ifsc,
        "profileImageUrl": profileImageUrl,
        "idProofImageUrl": idProofImageUrl,
        "panImageUrl": panImageUrl,
        "bankPassbookImageUrl": bankPassbookImageUrl,
      };

  static List<FacultyModel> parseItems(productJson) {
    try {
      var list = productJson as List;
      List<FacultyModel> pros =
          list.map((data) => FacultyModel.fromJson(data)).toList();
      return pros;
    } catch (_) {}
    return [];
  }

  FacultyModel copyItem() => FacultyModel(
        id: id,
        centerId: centerId,
        centerName: centerName,
        firstName: firstName,
        lastName: lastName,
        userType: userType,
        userGender: userGender,
        dob: dob,
        phoneNumber: phoneNumber,
        email: email,
        address: address,
        qualification: qualification,
        experience: experience,
        remuneration: remuneration,
        isPartime: isPartime,
        bloodGroup: bloodGroup,
        idDocumentType: idDocumentType,
        idDocumentTypeName: idDocumentTypeName,
        idDocumentNumber: idDocumentNumber,
        employeeCode: employeeCode,
        panNumber: panNumber,
        bankName: bankName,
        bankBranch: bankBranch,
        accountNumber: accountNumber,
        ifsc: ifsc,
        profileImageUrl: profileImageUrl,
        idProofImageUrl: idProofImageUrl,
        panImageUrl: panImageUrl,
        bankPassbookImageUrl: bankPassbookImageUrl,
      );

  List<FacultyModel> copyItems(List<FacultyModel> items) {
    return items.map((e) => e.copyItem()).toList();
  }
}
