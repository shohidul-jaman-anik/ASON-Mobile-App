import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/constants.dart';
import '../../../utils/http_client.dart';
import '../model/contactus_model.dart';

class ContactUsRepo {
  ContactUsRepo({
    required this.apiClient,
    required this.sharedPreferences,
  });

  final HttpClient apiClient;
  final SharedPreferences sharedPreferences;

  Future<ContactusModel> contactus({
    required String firstName,
    required String userID,
    required String lastName,
    required String email,
    required String subject,
    required String message,
  }) async {
    final response = await apiClient.post(
      ApiConstants.contact,
      body: {
        "userId": userID,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "subject": subject,
        "message": message
      },
    );
    return ContactusModel.fromJson(response);
  }
}
