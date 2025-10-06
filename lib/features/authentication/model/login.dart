class Login {
  String userName;
  String password;

  Login({required this.userName, required this.password});

  factory Login.fromJson(Map<String, dynamic> json) {
    return Login(userName: json['userName'], password: json['password']);
  }

  Map<String, String> toJson() {
    return {'userName': userName, 'password': password};
  }
}
