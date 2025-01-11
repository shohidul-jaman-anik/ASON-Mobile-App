import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/constants.dart';
import '../../../utils/http_client.dart';
import '../model/gemma_history_model.dart';
import '../model/llama_history_model.dart';

class Chathistoryrepo {
  Chathistoryrepo({
    required this.apiClient,
    required this.sharedPreferences,
  });

  final HttpClient apiClient;
  final SharedPreferences sharedPreferences;

  Future<LlamaHistoryModel> fetchLlamaHistory({
    required String userID,
  }) async {
    if (kDebugMode) {
      print(ApiConstants.baseUrl + ApiConstants.llamaHistory + userID);
    }
    final response = await apiClient.get(
      ApiConstants.llamaHistory + userID,
    );
    return LlamaHistoryModel.fromJson(response);
  }
  Future<GemmaHistoryModel> fetchGemmaHistory({
    required String userID,
  }) async {
    if (kDebugMode) {
      print(ApiConstants.baseUrl + ApiConstants.gemmaHistory + userID);
    }
    final response = await apiClient.get(
      ApiConstants.gemmaHistory + userID,
    );
    return GemmaHistoryModel.fromJson(response);
  }

  Future<void> deleteLlamaHistory({
    required String chatID,
  }) async {
    final response = await apiClient.delete(
      ApiConstants.deleteLlamaHistory + chatID,
      body: {},
    );
    if (kDebugMode) {
      print("Deleted chat: $response");
    }
  }
  Future<void> deleteGemmaHistory({
    required String chatID,
  }) async {
    final response = await apiClient.delete(
      ApiConstants.deleteGemmaHistory + chatID,
      body: {},
    );
    if (kDebugMode) {
      print("Deleted chat: $response");
    }
  }
}
