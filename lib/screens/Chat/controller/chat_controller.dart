import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../../utils/common_utils.dart';
import '../../../utils/key_chain.dart';
import '../../history/controller/history_controller.dart';
import '../model/response_chunk_model.dart';
import '../repo/chat_repo.dart';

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
  // List<String> models = ["Llama 3.1 8B", "Gemma 2 9B", "Smaug 34B"];
  final String llama = "Llama 3.1 8B";
  Rx<String> selectedValue =  "Llama 3.1 8B".obs;
  var selectedModel = "Llama 3.1 8B".obs;
  late final IO.Socket llamaSocket;
  late final IO.Socket gemmaSocket;
  var messageController = TextEditingController();
  ScrollController scrollController = ScrollController();
  SharedPreferences prefs = Get.find();
  HistoryController historyController = Get.find();
  @override
  void onInit() {
    super.onInit();
    _initializeLlamaSocket();
    _initializeGemmaSocket();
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
    llamaSocket.dispose(); // Clean up the socket connection
    gemmaSocket.dispose(); // Clean up the socket connection
    super.dispose();
  }


  void _scrollToBottom() {
      // Ensure that the scrolling happens only after the UI has updated
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
  }

  void _initializeLlamaSocket() {
    // llamaSocket = IO.io('https://insocloud.com/llama', <String, dynamic>{
    //   'transports': ['websocket'],
    //   'autoConnect': false,
    // });
    //
    // llamaSocket.on('response_chunk_received', (data) {
    //   print('response_chunk_received: $data');
    //   var res = ChunkWrapper.fromJson(data);
    //   Message botMessage = Message(text: res.chunk.response, isUser: false);
    //   botMessage.isChunk = !res.chunk.done;
    //   updateMessages(botMessage,true);
    //   _scrollToBottom();
    // });
    //
    // llamaSocket.connect();
    //
    // llamaSocket.onConnect((_) {
    //   print('Connected to Llama namespace');
    // });
    //
    // llamaSocket.on('response_received', (data) {
    //   print('response_received: $data ');
    //   historyController.fetchLlamaHistory();
    // });
    //
    // llamaSocket.onDisconnect((_) {
    //   print('Disconnected from Llama namespace');
    // });
  }


  void _initializeGemmaSocket() {
    // gemmaSocket = IO.io('https://insocloud.com/gemma', <String, dynamic>{
    //   'transports': ['websocket'],
    //   'autoConnect': false,
    // });
    //
    // gemmaSocket.on('gemma_response_chunk_received', (data) {
    //   print('gemma_response_chunk_received: $data');
    //   var res = ChunkWrapper.fromJson(data);
    //   Message botMessage = Message(text: res.chunk.response, isUser: false);
    //   botMessage.isChunk = !res.chunk.done;
    //   updateMessages(botMessage,false);
    //   _scrollToBottom();
    // });
    //
    // gemmaSocket.connect();
    //
    // gemmaSocket.onConnect((_) {
    //   print('Connected to gamma namespace');
    // });
    // //
    // gemmaSocket.on('gemma_response_received', (data) {
    //   print('gemma_response_received: $data ');
    //   historyController.fetchGemmaHistory();
    // });
    //
    // gemmaSocket.onDisconnect((_) {
    //   print('Disconnected from Llama namespace');
    // });
  }

  // void stop(){
  //   print('end');
  //   llamaSocket.emit('end',(data){
  //     print('end Response : $data');
  //   });
  //   isAiTyping.value = false;
  // }
  void stop() {
    print('end');
    if(isLlama.value){
    llamaSocket.emit('end', {
      'userId': prefs.getString('userId'),
      'sessionId': currentSessionId
    });
    }else{
    gemmaSocket.emit('end', {
      'userId': prefs.getString('userId'),
      'sessionId': currentSessionId
    });
    }
    isAiTyping.value = false;
  }


  // Function to update the selected model
  void updateModel(String model) {
    selectedModel.value = model;
  }

  Future<void> sendMessageToLlama(String text,) async {
    stopResponse = false;
    if (text.isEmpty) {
      return;
    }

    print('send message to Llama');
    isAiTyping.value = true;
    // Insert the user's message
    Message userMessage = Message(text: text, isUser: true);
    updateMessages(userMessage,true); // Update UI with user's message

    isTyping.value = true;
    // Send message via socket
    llamaSocket.emit('ask_question', {
      'userId': prefs.getString('userId'),
      'prompt': text,
      'sessionId' : currentSessionId
    });
    isTyping.value = false;
  }




  Future<void> sendMessageToGemma(String text) async {
    stopResponse = false;
    if (text.isEmpty) {
      return;
    }

    print('send message to gemma');
    // Insert the user's message
    Message userMessage = Message(text: text, isUser: true);
    updateMessages(userMessage,false); // Update UI with user's message

    isTyping.value = true;
    isAiTyping.value = true;

    // Send message via socket
    gemmaSocket.emit('gemma_ask_question', {
      'userId': prefs.getString('userId'),
      'prompt': text,
      'sessionId' : currentSessionId
    });
      print('userID : ${prefs.getString('userId')}');
      print('currentSessionId $currentSessionId');
    isTyping.value = false;
  }


  void updateMessages(Message message, bool isLlama) {

    // Insert the new message at the beginning of the list
    if ((isLlama? llamaMessages.isNotEmpty : gemmaMessages.isNotEmpty) && (isLlama ? llamaMessages.last.isChunk : gemmaMessages.last.isChunk)) {
     isLlama? llamaMessages.add(llamaMessages.removeLast().addChunk(message)) : gemmaMessages.add(gemmaMessages.removeLast().addChunk(message)) ;
    } else {
     isLlama? llamaMessages.add(message) : gemmaMessages.add(message);
    }

    if (!message.isChunk) {
      isAiTyping.value = false;
    }

    print('update message');
    // Scroll to the bottom of the chat (if applicable)
    scrollToBottom();

    // Optionally refresh the messages list (depends on your UI framework, like GetX, etc.)
   isLlama? llamaMessages.refresh() : gemmaMessages.refresh(); // Only needed if you're using an observable like in GetX or another reactive state management system
  }

  void removeAllMessages() {
    llamaMessages.clear();
    gemmaMessages.clear();
  }

  void clearMessageController() {
    messageController.clear();
  }

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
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
