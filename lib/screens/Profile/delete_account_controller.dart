import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/constants.dart';
import '../../utils/http_client.dart';
import '../auth/controller/auth_controller.dart';

class DeleteAccountController extends GetxController {
  sendDeleteAccountOTP() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();

    HttpClient apiClient = HttpClient(
        appBaseUrl: ApiConstants.baseUrl, sharedPreferences: preferences);
    apiClient.delete(
        "${ApiConstants.deleteUserOTP}/${preferences.getString('userId')}");
  }

  deleteAccount(otp) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    HttpClient apiClient = HttpClient(
        appBaseUrl: ApiConstants.baseUrl, sharedPreferences: preferences);
    try {
      var response = await apiClient.delete(
          "${ApiConstants.deleteUser}/${preferences.getString('userId')}",
          body: {
            "otp": otp,
          });
      if (response['error'] == null) {
        Get.find<AuthController>().logout();
      } else {
        // Get.snackbar("Error", response['error']);
      }
    } catch (e) {
      // Get.snackbar("Error", e.toString());
    }
  }
}
