import 'package:flutter/foundation.dart';

class RegisterModel {
  int? status;
  String? message;
  String? error;
  String? responseDesc;

  RegisterModel(
      {required this.status,
      required this.message,
      this.error,
      this.responseDesc});
  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    if (kDebugMode) {
      print(json);
    }
    return RegisterModel(
        status: json['status'],
        message: json['message'],
        error: json['error'],
        responseDesc: json['responseDesc']);
  }
}
