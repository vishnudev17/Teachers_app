class ResetPassword {
  String userId, otp, newPassword;

  ResetPassword(
      {required this.newPassword, required this.otp, required this.userId});
  Map<String, String> toJson() {
    return {"newPassword": newPassword, "otp": otp, "userId": userId};
  }
}
