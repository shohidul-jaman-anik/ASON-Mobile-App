import 'package:ason/screens/history/controller/history_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/home_screen.dart';
import '../../onboard/onboarding_screen.dart';
import '../../splash/splash_screen.dart';
import '../model/register_model.dart';
import '../model/user_login.dart';
import '../repo/auth_repo.dart';

HistoryController historyController = Get.find();

class AuthController extends GetxController implements GetxService {
  AuthController({required this.authRepo});
  final AuthRepo authRepo;
  final RxBool _isLoading = false.obs;
  RxBool get isLoading => _isLoading;

  Future<RegisterModel?> register({
    required String email,
    required String password,
  }) async {
    _isLoading.value = true;
    update();
    try {
      final response = await authRepo.signUp(email: email, password: password);
      if (kDebugMode) {
        print(response.responseDesc);
      }
      if (response.status == 201) {
        return response;
      } else {
        Get.snackbar(
          "User registration error",
          response.message ?? response.error ?? response.responseDesc ?? "",
        );
        //throw Exception(response);
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      _isLoading.value = false;
      update();
    }
    return null;
  }

  Future<UserLogin?> login({
    required String email,
    required String password,
  }) async {
    _isLoading.value = true;
    update();
    try {
      final response = await authRepo.login(email: email, password: password);
      final user = await authRepo.getUser(email: email);
      if (response.token != null) {
        await authRepo.saveLoginSession(
          token: response.token!,
          userId: user.id ?? "",
          email: email,
        );
        historyController.fetchLlamaHistory();
        historyController.update();
        return response;
      } else if (response.responseDesc != null || response.error != null) {
        Get.snackbar('Authentication Error', response.responseDesc ?? response.error ?? "",
            colorText: Colors.black, duration: const Duration(seconds: 1));
        return null;
      } else {
        throw Exception(response);
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      _isLoading.value = false;
      update();
    }
  }

  checkLogin(prefs) {
    final data = authRepo.checkLogin();
    if (data == null) {
      // Get.to(() => HomeScreen());
      //Get.to(() => OnboardingScreen());
    } else {
      // authRepo.updateToken(token: data);
      Get.to(() => HomeScreen());
    }
  }

  logout() {
    try {
      authRepo.removeLoginSession();
    } finally {
      Get.offAll(SplashScreen());
    }
  }
}
