import 'package:ason/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../../utils/common_utils.dart';
import '../../../utils/key_chain.dart';
import '../../history/controller/history_controller.dart';
import '../model/response_chunk_model.dart';
import '../repo/chat_repo.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

class ChatController extends GetxController {
  final ChatRepo chatRepo = Get.find<ChatRepo>();
  var numberOfMessageLeft = 5.obs;
  var isTyping = false.obs;
  var isAiTyping = false.obs;
  var isLlama = true.obs;
  var chatTitle = 'Chat'.obs;
  var llamaMessages = <Message>[].obs;
  var gemmaMessages = <Message>[].obs;
  var stopResponse = false;
  var isMessageTextEmpty = true.obs;
  List<String> models = ["Llama 3.1 8B", "Gemma 2 9B"];
  final String llama = "Llama 3.1 8B";
  Rx<String> selectedValue = "Llama 3.1 8B".obs;
  var selectedModel = "Llama 3.1 8B".obs;
  var messageController = TextEditingController();
  ScrollController scrollController = ScrollController();
  SharedPreferences prefs = Get.find();
  HistoryController historyController = Get.find();

  @override
  void onInit() {
    super.onInit();
    Keychain().getNumberOfFreeMessages().then((value) {
      // this.numberOfMessageLeft.value = value;
    });
    ever(isLlama, (_) => updateSelectedValue());
  }

  void updateSelectedValue() {
    selectedValue.value = isLlama.value ? "Llama 3.1 8B" : "Gemma 2 9B";
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  // void _scrollToBottom() {
  //   scrollController.animateTo(
  //     scrollController.position.maxScrollExtent,
  //     duration: const Duration(milliseconds: 300),
  //     curve: Curves.easeOut,
  //   );
  // }

  void stop() {
    print('end');
    isAiTyping.value = false;
  }

  void updateModel(String model) {
    selectedModel.value = model;
  }

  Future<void> sendMessageToLlama(String text) async {
    stopResponse = false;
    if (text.isEmpty) {
      return;
    }

    debugPrint('send message to Llama');
    isAiTyping.value = true;
    Message userMessage = Message(text: text, isUser: true);
    updateMessages(userMessage, true);

    isTyping.value = true;

    // generate new session id if current session is null
    currentSessionId ??= CommonUtils.generateRandomString(48);

    debugPrint('currentSessionId: $currentSessionId, text: $text, user: ${prefs.getString('userId')}');

    var response = await http.post(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.chatResponse}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'user': prefs.getString('userId'),
        'sessionId': currentSessionId,
        'prompt': text,
      }),
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      Message botMessage = Message(text: data['data']['reply'], isUser: false);
      updateMessages(botMessage, true);
      update();
    } else {
      debugPrint('Failed to send message to Llama');
    }

    isTyping.value = false;
  }

  Future<void> sendMessageToGemma(String text) async {
    stopResponse = false;
    if (text.isEmpty) {
      return;
    }

    print('send message to Gemma');
    Message userMessage = Message(text: text, isUser: true);
    updateMessages(userMessage, false);

    isTyping.value = true;
    isAiTyping.value = true;

    var response = await http.post(
      Uri.parse('https://insocloud.com/gemma'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'user': prefs.getString('userId'),
        'sessionId': currentSessionId,
        'prompt': text,
      }),
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      Message botMessage = Message(text: data['response'], isUser: false);
      updateMessages(botMessage, false);
    } else {
      print('Failed to send message to Gemma');
    }

    isTyping.value = false;
  }

  void updateMessages(Message message, bool isLlama) {
    if ((isLlama ? llamaMessages.isNotEmpty : gemmaMessages.isNotEmpty) && (isLlama ? llamaMessages.last.isChunk : gemmaMessages.last.isChunk)) {
      isLlama ? llamaMessages.add(llamaMessages.removeLast().addChunk(message)) : gemmaMessages.add(gemmaMessages.removeLast().addChunk(message));
    } else {
      isLlama ? llamaMessages.add(message) : gemmaMessages.add(message);
    }

    if (!message.isChunk) {
      isAiTyping.value = false;
    }

    debugPrint('update message');
    Future.delayed(const Duration(milliseconds: 100), () {
      scrollToBottom();
    });
    isLlama ? llamaMessages.refresh() : gemmaMessages.refresh();
  }

  void removeAllMessages() {
    llamaMessages.clear();
    gemmaMessages.clear();
  }

  void clearMessageController() {
    messageController.clear();
  }

  // void scrollToBottom() {
  //   Future.delayed(const Duration(milliseconds: 100), () {
  //     scrollController.animateTo(
  //       0,
  //       duration: const Duration(milliseconds: 200),
  //       curve: Curves.easeOut,
  //     );
  //   });
  // }
  void scrollToBottom() {
    final ChatController chatController = Get.find();
    chatController.scrollController.animateTo(
      chatController.scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOut,
    );
  }
}

class Message {
  String text;
  final bool isUser;
  bool isChunk = false;

  Message({required this.text, required this.isUser});

  Message addChunk(Message msg) {
    isChunk = msg.isChunk;
    text += msg.text;
    return this;
  }
}
