import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/constants.dart';
import '../../../utils/http_client.dart';
import '../model/profile_model.dart';
import '../model/register_model.dart';
import '../model/user_login.dart';

class AuthRepo {
  AuthRepo({
    required this.apiClient,
    required this.sharedPreferences,
  });

  final HttpClient apiClient;
  final SharedPreferences sharedPreferences;

  Future<UserLogin> login({
    required String email,
    required String password,
  }) async {
    final response = await apiClient.post(
      ApiConstants.login,
      body: {
        "email": email,
        "password": password,
      },
    );
    return UserLogin.fromJson(response);
  }

  Future<User> getUser({
    required String email,
  }) async {
    final response = await apiClient.get(
      "${ApiConstants.user}/$email",
    );
    return User.fromJson(response);
  }

  Future<RegisterModel> signUp({
    required String email,
    required String password,
  }) async {
    final response = await apiClient.post(
      ApiConstants.signUp,
      body: {
        "email": email,
        "password": password,
        "confirmPassword": password,
      },
    );
    return RegisterModel.fromJson(response);
  }

  Future<void> updateToken({required String token}) async {
    apiClient.token = token;
    apiClient.updateHeader(token);
  }

  Future<void> saveLoginSession({
    required String token,
    required String userId,
    required String email,
  }) async {
    try {
      apiClient.token = token;
      apiClient.updateHeader(token);
      if (kDebugMode) {
        print("Saving token: $token");
      }
      if (kDebugMode) {
        print("Saving userId: $userId");
      }
      await sharedPreferences.setString('token', token);
      await sharedPreferences.setString('userId', userId);
      await sharedPreferences.setString('email', email);
    } catch (e) {
      rethrow;
    }
  }

  String? checkLogin() {
    final data = sharedPreferences.getString('token');
    if (data != null) {
      return data;
    }
    return null;
  }

  Future<void> removeLoginSession() async {
    try {
      apiClient.token = null;
      await sharedPreferences.clear();
    } catch (e) {
      rethrow;
    }
  }
}
