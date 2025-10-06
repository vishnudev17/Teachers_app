class Token {
  String accessToken, refreshToken;

  Token({required this.accessToken, required this.refreshToken});

  factory Token.fromJson(Map<String, dynamic> json) {
    return Token(
        accessToken: json['content']['authTokenDTO']['accessToken'],
        refreshToken: json['content']['authTokenDTO']['refreshToken']);
  }

  factory Token.fromLocalStorage(Map<String, dynamic> json) {
    return Token(
        accessToken: json['accessToken'], refreshToken: json['refreshToken']);
  }

  Map<String, dynamic> toJson() {
    return {"accessToken": accessToken, "refreshToken": refreshToken};
  }
}
