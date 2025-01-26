import 'package:flutter/material.dart';

SizedBox space1 = const SizedBox(height: 10);
SizedBox space2 = const SizedBox(height: 20);

class ApiConstants {
  // static const String baseUrl = "https://inso-backend.onrender.com/api/v1/";
  // static const String baseUrl = "https://insocloud.com/api/v1/";
  // static const String baseUrl = "https://inso-backend.onrender.com/api/v1";
  static const String baseUrl = "https://ason-backend.onrender.com/api/v1";
  static const String login = "/auth/login";
  static const String user = "/auth/user";
  static const String deleteUser = "/auth/delete-account";
  static const String deleteUserOTP = "/auth/delete-account-otp";
  static const String signUp = "/auth/register";
  static const String contact = "/contact";
  static const String forgotPassworad = "/auth/forget-password";
  static const String resetPassworad = "/auth/reset-password";
  static const String llamaHistory = "/groq/get-response-from-db/";
  static const String gemmaHistory = "/gemma2-ai/get-all-response-by-userid/";
  static const String deleteLlamaHistory = "/groq/delete-single-response/";
  static const String deleteGemmaHistory = "/gemma2-ai/delete-single-response/";
  static const String feedback = "/suggestion-and-report";
  static const String chatResponse = "/groq/get-response/";
}
