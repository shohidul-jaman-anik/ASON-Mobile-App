import 'package:flutter/foundation.dart';

class ForgotpasswordModel {
  final int? statusCode;
  final bool? success;
  final String? status;
  final String? message;
  final String? responseDesc;
  final String? error;

  ForgotpasswordModel({
    required this.statusCode,
    required this.success,
    required this.message,
    required this.responseDesc,
    required this.error,
    required this.status,
  });

  factory ForgotpasswordModel.fromJson(Map<String, dynamic> json) {
    if (kDebugMode) {
      print(json);
    }
    return ForgotpasswordModel(
      statusCode: json['statusCode'],
      responseDesc: json['responseDesc'],
      status: json['status'],
      success: json['success'],
      message: json['message'],
      error: json['error'],
    );
  }
}
