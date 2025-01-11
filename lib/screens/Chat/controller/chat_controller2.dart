import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../../utils/key_chain.dart';
import '../model/chat_message.dart';
import '../model/response_chunk_model.dart';
import '../repo/chat_repo.dart';

class ChatController extends GetxController {
  final ChatRepo chatRepo = Get.find<ChatRepo>();
  var numberOfMessageLeft = 5.obs;
  var isTyping = false.obs;
  var isAiTyping = false.obs;
  var chatTitle = 'Chat'.obs;
  var messages = <Message>[].obs;
  var stopResponse = false;
  var isMessageTextEmpty = true.obs;
  var messageController = TextEditingController();
  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    _initializeSocket();
    Keychain().getNumberOfFreeMessages().then((value) {
      // this.numberOfMessageLeft.value = value;
    });
  }

  List<String> models = ["Llama 3.1 8B", "Gemma 2 9B", "Smaug 34B"];

  // Observable selected model
  var selectedModel = "Llama 3.1 8B".obs;
  late final IO.Socket socket;

  void _initializeSocket() {
    socket = IO.io('https://insocloud.com/llama', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket.on('response_chunk_received', (data) {
      print('response_chunk_received: $data');
      var res = ChunkWrapper.fromJson(data);
      Message botMessage = Message(text: res.chunk.response, isUser: false);
      botMessage.isChunk = !res.chunk.done;
      updateMessages(botMessage);
    });

    socket.connect();

    socket.onConnect((_) {
      print('Connected to Llama namespace');
    });

    socket.on('response_received', (data) {
      print('response_received: $data ');
    });

    socket.onDisconnect((_) {
      print('Disconnected from Llama namespace');
    });
  }

//  Future<void> _sendMessage(String prompt) async{
//   if (prompt.isNotEmpty) {
//     socket.emit('ask_question', {
//       'prompt': prompt,
//       // 'userId': 'user123', // Replace with actual user ID
//       // Optionally, include sessionId if needed
//     });
//     _controller.clear();
//   }
// }

  @override
  void dispose() {
    socket.dispose();
    super.dispose();
  }

  Future<void> sendMessage(String text) async {
    stopResponse = false;
    if (text.isEmpty) {
      return;
    }

    print('send message');
    // Insert the user's message
    Message userMessage = Message(text: text, isUser: true);
    updateMessages(userMessage); // Update UI with user's message

    isTyping.value = true;
    isAiTyping.value = true;

    // Send message via socket
    socket.emit('ask_question', {
      'prompt': text,
    });

    print('message : $messages');
    // Now you wait for the server to respond with 'chat-response' event

    // The server should respond with the event and message, as shown in the
    // socket.on('chat-response', (data) {...}) block above.

    isTyping.value = false;
  }

  void updateMessages(Message message) {
    // Insert the new message at the beginning of the list
    if (messages.isNotEmpty && messages.last.isChunk) {
      messages.add(messages.removeLast().addChunk(message));
    } else {
      messages.add(message);
    }
    print('update message');
    // Scroll to the bottom of the chat (if applicable)
    scrollToBottom();

    // Optionally refresh the messages list (depends on your UI framework, like GetX, etc.)
    messages
        .refresh(); // Only needed if you're using an observable like in GetX or another reactive state management system
  }

// Function to update the selected model
  void updateModel(String model) {
    selectedModel.value = model;
  }

  // Future<void> sendMessage(
  //   String text,
  // ) async {
  //   stopResponse = false;
  //   if (text.isEmpty) {
  //     return;
  //   }
  //   messages.insert(0, Message(text: text, isUser: true));
  //   isTyping.value = true;
  //   isAiTyping.value = true;
  //   try {
  //     // Initialize a new bot message to keep updating
  //     Message botMessage = Message(text: '', isUser: false);
  //
  //     var message = "";
  //     ChatResponse chtRespns = await chatRepo.fetchChatResponse(text);
  //     message = chtRespns.data?.responseData?.response ?? "";
  //     currentSessionId = chtRespns.data?.sessionId ?? "";
  //     if (kDebugMode) {
  //       print(currentSessionId);
  //     }
  //     if (kDebugMode) {
  //       print(message);
  //     }
  //     messages.insert(0, botMessage);
  //     scrollToBottom();
  //     isTyping.value = false;
  //
  //     if (message.isNotEmpty &&
  //         message.startsWith('"') &&
  //         message.endsWith('"')) {
  //       message = message.substring(1, message.length - 1);
  //     }
  //
  //     final List<String> words = message.split(' ');
  //
  //     for (int i = 0; i < words.length; i++) {
  //       if (stopResponse) {
  //         break;
  //       }
  //       await Future.delayed(const Duration(milliseconds: 100));
  //       botMessage.text += '${words[i]} ';
  //       // messages.refresh();
  //     }
  //     isAiTyping.value = false;
  //     await Keychain().decreaseNumberOfFreeMessages();
  //     // this.numberOfMessageLeft.value =
  //     //     await Keychain().getNumberOfFreeMessages();
  //   } catch (e) {
  //     isAiTyping.value = false;
  //     if (kDebugMode) {
  //       print('Error fetching chat response: ${e.toString()}');
  //     }
  //     Get.find<AuthController>().logout();
  //     messages.insert(
  //         0, Message(text: 'Error: ${e.toString()}', isUser: false));
  //     removeAllMessages();
  //   } finally {
  //     isTyping.value = false;
  //   }
  // }

  void removeAllMessages() {
    // messages= [];
    messages.value = [];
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
