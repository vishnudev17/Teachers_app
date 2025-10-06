class VerifyOTP {
  String userID, otp;

  VerifyOTP({required this.userID, required this.otp});

  factory VerifyOTP.fromJson(Map<String, dynamic> json) {
    return VerifyOTP(userID: json['userId'], otp: json['otp']);
  }

  Map<String, dynamic> toJson() {
    return {
      "userId":userID,
      "otp":otp
    };
  }
}
