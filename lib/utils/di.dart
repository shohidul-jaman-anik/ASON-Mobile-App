import 'package:ason/screens/history/controller/history_controller.dart';
import 'package:ason/utils/http_client.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/Chat/repo/chat_repo.dart';
import '../screens/ContactUs/repo/contactus_repo.dart';
import '../screens/ForgotPassword/repo/forgotpassword_repo.dart';
import '../screens/LeaveFeedback/repo/feedback_repo.dart';
import '../screens/auth/controller/auth_controller.dart';
import '../screens/auth/repo/auth_repo.dart';
import '../screens/history/repo/chat_history_repo.dart';
import '../screens/model/model_controller.dart';
import 'constants.dart';

Future<void> init() async {
  // Core
  final sharedPreferences = await SharedPreferences.getInstance();
  Get.lazyPut(() => sharedPreferences, fenix: true);
  Get.lazyPut(
    () => HttpClient(
      appBaseUrl: ApiConstants.baseUrl,
      sharedPreferences: Get.find(),
    ),
  );

  /// [Repository]
  // Auth repo
  Get.lazyPut(
    () => AuthRepo(apiClient: Get.find(), sharedPreferences: Get.find()),
  );
  Get.lazyPut(
    () => ChatRepo(apiClient: Get.find(), sharedPreferences: sharedPreferences),
    fenix: true,
  );
  Get.lazyPut(
    () => ForgotpasswordRepo(apiClient: Get.find(), sharedPreferences: sharedPreferences),
  );
  Get.lazyPut(
    () => ContactUsRepo(apiClient: Get.find(), sharedPreferences: sharedPreferences),
  );
  Get.lazyPut(
    () => Chathistoryrepo(apiClient: Get.find(), sharedPreferences: sharedPreferences),
    fenix: true,
  );
  Get.lazyPut(
    () => FeedbackRepo(apiClient: Get.find(), sharedPreferences: sharedPreferences),
  );

  //  Partner repo

  // [Controller]
  // Auth controller
  Get.lazyPut(() => AuthController(authRepo: Get.find()));
  Get.lazyPut(() => HistoryController(), fenix: true);

  Get.lazyPut(() => ModelController(sharedPreferences: Get.find()));
  //  Partner controller
}
