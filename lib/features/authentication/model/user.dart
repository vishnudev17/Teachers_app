import 'package:goethe_teachers_mobile_app/features/authentication/model/token.dart';

class User {
  String email, phoneNumber, firstName, lastName, userId, centerId, dob;
  int gender,userType;

  Token? token;
  User(
      {required this.centerId,
      required this.email,
      required this.firstName,
      required this.lastName,
      required this.phoneNumber,
      required this.userId,
      required this.dob,
      required this.gender,
      required this.userType,
      this.token});

  factory User.fromJson(Map<String, dynamic> json) {
    var userDTO = json['content']['userDTO'];
    return User(
        token: Token.fromJson(json),
        centerId: userDTO['centerId'],
        email: userDTO['email'],
        firstName: userDTO['firstName'],
        lastName: userDTO['lastName'],
        phoneNumber: userDTO['phoneNumber'],
        dob: userDTO['dob'],
        gender: userDTO['userGender'],
        userType: userDTO['userType'],
        userId: json['content']['userDTO']['userId']);
  }

  factory User.fromLocalStorage(Map<String, dynamic> json) {
    return User(
        centerId: json['centerId'],
        email: json['email'],
        firstName: json['firstName'],
        lastName: json['lastName'],
        phoneNumber: json['phoneNumber'],
        dob: json['dob'],
        gender: json['userGender'],
        userType: json['userType'],
        userId: json['userId']);
  }

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "centerId": centerId,
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "phoneNumber": phoneNumber,
      "userType":userType,
      "userGender":gender,
      "dob":dob
    };
  }
}
