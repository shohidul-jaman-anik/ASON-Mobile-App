import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/feedback_model.dart';
import '../repo/feedback_repo.dart';

class FeedbackController extends GetxController {
  final FeedbackRepo _feedbackRepo = Get.find<FeedbackRepo>();
  var isLoading = false.obs;
  TextEditingController messageController = TextEditingController();

  Future<bool> feedback() async {
    var userID = _feedbackRepo.sharedPreferences.getString('userId') ?? "";
    isLoading.value = true;
    String message = messageController.text.trim();

    try {
      isLoading.value = true;
      FeedbackModel respone =
          await _feedbackRepo.feedback(feedback: message, userID: userID);
      isLoading.value = false;

      if (respone.success == true) {
        onsuccess();
        return true;
      } else {
        isLoading.value = false;
        // Get.snackbar("Error", respone.message ?? respone.error ?? "",
        //     colorText: Colors.black);
        return false;
      }
    } catch (e) {
      isLoading.value = false;
      // Get.snackbar("Error", e.toString(), colorText: Colors.black);
      return false;
    }
  }

  onsuccess() {
    messageController.clear();
  }
}
