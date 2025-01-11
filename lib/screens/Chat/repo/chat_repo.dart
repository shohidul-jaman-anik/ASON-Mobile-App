import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/common_utils.dart';
import '../../../utils/constants.dart';
import '../../../utils/http_client.dart';
import '../model/chat_message.dart';

class ChatRepo {
  ChatRepo({
    required this.apiClient,
    required this.sharedPreferences,
  });

  final HttpClient apiClient;
  final SharedPreferences sharedPreferences;

  // Stream<String> fetchChatResponseStream(
  //     String text, String? sessionId) async* {
  //   var userID = sharedPreferences.getString('userId') ?? "";
  //   final responseStream =
  //       await apiClient.getStream(ApiConstants.chatResponse, queryParameters: {
  //     'prompt': text,
  //     'userId': userID,
  //   });
  //
  //   await for (var response in responseStream) {
  //     yield response;
  //   }
  // }

  Future<ChatResponse> fetchChatResponse(String prompt) async {
    final response = await apiClient.post(
      ApiConstants.chatResponse,
      body: {
        "userId": sharedPreferences.getString('userId'),
        "prompt": prompt,
        "sessionId": currentSessionId,
      },
      headers: {'Content-Type': 'application/json'},
    );
    if (kDebugMode) {
      print({
      "userId": sharedPreferences.getString('userId'),
      "prompt": prompt,
      "sessionId": currentSessionId,
    });
    }
    return ChatResponse.fromJson(response);
  }

  Future<void> saveChatSession({
    required String prompt,
    required String response,
  }) async {
    try {
      await sharedPreferences.setString('last_chat_prompt', prompt);
      await sharedPreferences.setString('last_chat_response', response);
    } catch (e) {
      rethrow;
    }
  }

  String? getLastChatPrompt() {
    return sharedPreferences.getString('last_chat_prompt');
  }

  String? getLastChatResponse() {
    return sharedPreferences.getString('last_chat_response');
  }

  Future<void> clearChatSession() async {
    try {
      await sharedPreferences.remove('last_chat_prompt');
      await sharedPreferences.remove('last_chat_response');
    } catch (e) {
      rethrow;
    }
  }
}
