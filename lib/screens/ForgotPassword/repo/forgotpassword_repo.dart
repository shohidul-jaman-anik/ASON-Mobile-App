import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/constants.dart';
import '../../../utils/http_client.dart';
import '../model/forgotpassword_model.dart';

class ForgotpasswordRepo {
  ForgotpasswordRepo({
    required this.apiClient,
    required this.sharedPreferences,
  });

  final HttpClient apiClient;
  final SharedPreferences sharedPreferences;

  Future<ForgotpasswordModel> forgotPassword({
    required String userID,
    required String email,
  }) async {
    final response = await apiClient.post(
      ApiConstants.forgotPassworad,
      body: {"email": email},
    );
    return ForgotpasswordModel.fromJson(response);
  }

  Future<ForgotpasswordModel> resetPassword({
    required String email,
    required String newPassword,
    required String otp,
  }) async {
    final response = await apiClient.post(
      ApiConstants.resetPassworad,
      body: {
        "email": email,
        "newPassword": newPassword,
        "otp": otp,
      },
    );
    return ForgotpasswordModel.fromJson(response);
  }
}
