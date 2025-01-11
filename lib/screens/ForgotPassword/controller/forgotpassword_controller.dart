import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/forgotpassword_model.dart';
import '../repo/forgotpassword_repo.dart';
import '../view/forgotpasswordotp_screen.dart';

class ForgotpasswordController extends GetxController {
  final ForgotpasswordRepo _forgotpasswordRepo = Get.find<ForgotpasswordRepo>();
  var isLoading = false.obs;

  TextEditingController emailController = TextEditingController();

  Future<bool> forgotPassword() async {
    var userID =
        _forgotpasswordRepo.sharedPreferences.getString('userId') ?? "";
    isLoading.value = true;
    String email = emailController.text.trim();
    try {
      isLoading.value = true;
      ForgotpasswordModel respone = await _forgotpasswordRepo.forgotPassword(
        userID: userID,
        email: email,
      );
      isLoading.value = false;

      if (respone.status == "Success") {
        onsuccess();
        return true;
      } else {
        isLoading.value = false;
        // Get.snackbar("Error", respone.responseDesc ?? respone.error ?? "",
        //     colorText: Colors.black);
        return false;
      }
    } catch (e) {
      isLoading.value = false;
      // Get.snackbar("Error", e.toString(), colorText: Colors.black);
      return false;
    }
  }

  Future<String> resetPassword(email, newPassword, otp) async {
    try {
      isLoading.value = true;
      ForgotpasswordModel respone = await _forgotpasswordRepo.resetPassword(
          email: email, newPassword: newPassword, otp: otp);
      isLoading.value = false;
      if (respone.message?.isNotEmpty == true) {
        return respone.message!;
      } else {
        isLoading.value = false;
        // Get.snackbar("Error", respone.responseDesc ?? respone.error ?? "",
        //     colorText: Colors.black);
        return "";
      }
    } catch (e) {
      isLoading.value = false;
      // Get.snackbar("Error", e.toString(), colorText: Colors.black);
      return "";
    }
  }

  onsuccess() {
    Get.to(ForgotpasswordotpScreen(
      prefs: _forgotpasswordRepo.sharedPreferences,
      email: emailController.text,
    ));
  }
}
