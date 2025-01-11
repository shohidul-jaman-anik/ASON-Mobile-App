import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/constants.dart';
import '../../../utils/http_client.dart';
import '../model/feedback_model.dart';

class FeedbackRepo {
  FeedbackRepo({
    required this.apiClient,
    required this.sharedPreferences,
  });

  final HttpClient apiClient;
  final SharedPreferences sharedPreferences;

  Future<FeedbackModel> feedback({
    required String feedback,
    required String userID,
  }) async {
    final response = await apiClient.post(
      ApiConstants.feedback,
      body: {"userId": userID, "type": 'Feedback', "message": feedback},
    );
    return FeedbackModel.fromJson(response);
  }
}
