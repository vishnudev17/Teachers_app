class SendOTP {
  String emailId;
  final int _otpPurpose = 1;
  String? userId, otp;

  SendOTP({required this.emailId, this.otp, this.userId});

  factory SendOTP.fromjson(Map<String, dynamic> json) {
    return SendOTP(userId: json['content']['userId'], emailId: '');
  }

  Map<String, dynamic> toJson() {
    return {"otpPurpose": _otpPurpose, "emailId": emailId};
  }
}
