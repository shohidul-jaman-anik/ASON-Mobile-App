import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/contactus_model.dart';
import '../repo/contactus_repo.dart';

class ContactusController extends GetxController {
  final ContactUsRepo _contactUsRepo = Get.find<ContactUsRepo>();
  var isLoading = false.obs;
  TextEditingController firstController = TextEditingController();
  TextEditingController lastController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController messageController = TextEditingController();

  Future<bool> contactus() async {
    var userID = _contactUsRepo.sharedPreferences.getString('userId') ?? "";
    isLoading.value = true;
    String email = emailController.text.trim();
    String message = messageController.text.trim();
    String firstName = firstController.text.trim();
    String lastName = lastController.text.trim();
    String subject = subjectController.text.trim();
    try {
      isLoading.value = true;
      ContactusModel respone = await _contactUsRepo.contactus(
          email: email,
          message: message,
          firstName: firstName,
          lastName: lastName,
          subject: subject,
          userID: userID);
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
    firstController.clear();
    lastController.clear();
    emailController.clear();
    subjectController.clear();
    messageController.clear();
  }
}
