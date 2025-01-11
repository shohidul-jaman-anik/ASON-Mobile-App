class UserLogin {
  String? mgs;
  String? email;
  int? code;
  String? token;
  String? responseDesc;
  String? error;

  UserLogin({
    required this.mgs,
    required this.email,
    required this.token,
    this.code,
    this.error,
    this.responseDesc,
  });

  factory UserLogin.fromJson(Map<String, dynamic> json) {
    return UserLogin(
      mgs: json["mgs"],
      email: json["email"],
      token: json["token"],
      error: json["error"],
      code: json["code"],
      responseDesc: json["responseDesc"],
    );
  }

  Map<String, dynamic> toJson() => {
        "mgs": mgs,
        "email": email,
        "token": token,
      };
}
