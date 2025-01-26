import 'package:flutter/foundation.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

import '../model/gemma_history_model.dart';
import '../model/llama_history_model.dart';
import '../repo/chat_history_repo.dart';

final Chathistoryrepo _repo = Get.find<Chathistoryrepo>();

class HistoryController extends GetxController {
  var isLoading = false.obs;
  var isLoading1 = false.obs;
  var llamaChatHistory = <LlamaAiSessions>[].obs;
  var gemmaChatHistory = <Gemma2AiSessions>[].obs;
  Map<int, SlidableController> map = {};

  @override
  onInit() {
    super.onInit();
    fetchLlamaHistory();
    // fetchGemmaHistory();
  }

  Future<List<LlamaAiSessions>?> fetchLlamaHistory() async {
    closeAllSlidable();
    isLoading.value = true;
    var userID = _repo.sharedPreferences.getString('userId') ?? "";
    try {
      LlamaHistoryModel llamaResponse = await _repo.fetchLlamaHistory(userID: userID);
      if (llamaResponse.success == true) {
        llamaChatHistory.value = llamaResponse.data!.llamaAiSessions!.reversed.toList();
        update();
        isLoading.value = false;
        return llamaChatHistory;
      } else {
        isLoading.value = false;
        // Get.snackbar("Error", llamaResponse.message.toString(), colorText: Colors.black);
        update();
      }
    } catch (e) {
      isLoading.value = false;
      update();
      // Get.snackbar("Error", e.toString(), colorText: Colors.black);
      debugPrint("Error at history controller: $e");
    }
    return null;
  }

  // Future<List<Gemma2AiSessions>?> fetchGemmaHistory() async {
  //   closeAllSlidable();
  //   isLoading.value = true;
  //   var userID = _repo.sharedPreferences.getString('userId') ?? "";
  //   try {
  //     GemmaHistoryModel gemmaResponse = await _repo.fetchGemmaHistory(userID: userID);
  //     isLoading.value = false;
  //     if (gemmaResponse.success == true ) {
  //       gemmaChatHistory.value = gemmaResponse.data.gemma2AiSessions.reversed.toList();
  //       return gemmaResponse.data.gemma2AiSessions.reversed.toList();
  //     } else {
  //       isLoading.value = false;
  //       // Get.snackbar("Error", respone.message , colorText: Colors.black);
  //     }
  //   } catch (e) {
  //     isLoading.value = false;
  //     // Get.snackbar("Error", e.toString(), colorText: Colors.black);
  //   }
  //   return null;
  // }

  bool ifAnyDeleteButtonOpen() {
    for (var element in map.values) {
      if (element.actionPaneType.value == ActionPaneType.end) {
        return true;
      }
    }
    return false;
  }

  closeAllSlidable() {
    for (var element in map.values) {
      element.close();
    }
  }

  Future<void> deleteLlamaChat(String sessionId) async {
    try {
      await _repo.deleteLlamaHistory(chatID: sessionId);
      await fetchLlamaHistory();
    } catch (e) {
      // Handle errors if necessary

      if (kDebugMode) {
        print("Error deleting chat: $e");
      }
    }
  }
  // Future<void> deleteGemmaChat(String sessionId) async {
  //   try {
  //     await _repo.deleteGemmaHistory(chatID: sessionId);
  //    await fetchGemmaHistory();
  //   } catch (e) {
  //     // Handle errors if necessary

  //     if (kDebugMode) {
  //       print("Error deleting chat: $e");
  //     }
  //   }
  // }
}
