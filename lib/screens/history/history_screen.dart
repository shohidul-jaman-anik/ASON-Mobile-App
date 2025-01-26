import 'dart:convert';

import 'package:ason/screens/history/model/llama_history_model.dart';
import 'package:ason/utils/pallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

import '../../theme/theme_controller.dart';
import '../../utils/common_utils.dart';
import '../../utils/text_styles.dart';
import '../Chat/controller/chat_controller.dart';
import '../home/home_screen.dart';
import 'controller/history_controller.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> implements TickerProvider {
  HistoryController historyController = Get.put(HistoryController());
  ThemeController themeController = Get.find<ThemeController>();
  ChatController chat = Get.find<ChatController>();

  @override
  void initState() {
    historyController.fetchLlamaHistory();
    chat.isLlama.value = true;
    // historyController.gemmaChatHistory();
    super.initState();
  }

  Future<void> _refreshHistory() async {
    historyController.isLoading.value = true;
    //  chat.isLlama.value?
    await historyController.fetchLlamaHistory();
    historyController.update();
    // await  historyController.fetchGemmaHistory();
    historyController.isLoading.value = false;
  }

  void _showDeleteDialog(BuildContext context, var chat, bool isLlama) {
    var isDark = themeController.currentTheme == darkTheme;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          'Delete',
          style: boldText.copyWith(
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        content: Text(
          'Are you sure you want to delete this chat?',
          style: normalText.copyWith(fontSize: 12.5),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              Get.back(); // Just dismiss the dialog
            },
            child: Text(
              'Cancel',
              style: boldText.copyWith(
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              historyController.deleteLlamaChat(chat.id);
              // isLlama ? historyController.deleteLlamaChat(chat.id) : historyController.deleteGemmaChat(chat.id);
              Get.back();
            },
            child: Text(
              'Delete',
              style: boldText.copyWith(
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var isLight = themeController.currentTheme == lightTheme;
      var isDark = themeController.currentTheme == darkTheme;
      var isMidnight = themeController.currentTheme == midnightTheme;
      var isAmerica = themeController.currentTheme == americaTheme;
      var isNeutral = themeController.currentTheme == neutralTheme;
      var isOcean = themeController.currentTheme == oceanTheme;
      var isWolverine = themeController.currentTheme == wolverineTheme;
      var isSpartan = themeController.currentTheme == spartanTheme;
      ChatController chatController = Get.find();

      return Scaffold(
          backgroundColor: bgGreyColor,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: CupertinoColors.black,
            title: Text(
              'History',

              style: titleMediumText(context).copyWith(color: Colors.white),
              // style: boldText.copyWith(
              //   fontSize: 18.sp,
              //   color: isWolverine
              //       ? wolverineYellow
              //       : isDark ||
              //               isMidnight ||
              //               isAmerica ||
              //               isOcean ||
              //               isSpartan
              //           ? Colors.white
              //           : isLight
              //               ? Colors.white
              //               : Colors.black,
              // ),
            ),
            centerTitle: true,
          ),
          // appBar: AppBar(
          //   automaticallyImplyLeading: false,
          //   backgroundColor: CupertinoColors.black,
          //   centerTitle: true,
          //   title: Obx(() {
          //     return Theme(
          //       data: ThemeData.dark(),
          //       child: DropdownButton<String>(
          //         underline: Container(color: Colors.transparent),
          //         value: chatController.selectedValue.value,
          //         items: chatController.models.map((String option) {
          //           return DropdownMenuItem<String>(
          //             value: option,
          //             child: Text(option, style: titleMediumText(context).copyWith(color: Colors.white)),
          //           );
          //         }).toList(),
          //         onChanged: (String? newValue) {
          //           chatController.selectedValue.value = newValue!;
          //           chatController.isLlama.value = (newValue == chatController.llama);
          //         },
          //       ),
          //     );
          //   }),
          // ),
          body: Padding(
            padding: EdgeInsets.all(16.0.r),
            child: RefreshIndicator(
              onRefresh: _refreshHistory,
              child:
                  // historyController.isLoading.value
                  //     ? Center(
                  //         child: SizedBox(
                  //           width: 50.w,
                  //           height: 50.h,
                  //           child: CircularProgressIndicator(
                  //             color: isDark ? Colors.white : Colors.black,
                  //           ),
                  //         ),
                  //       )
                  //     :
                  (chatController.isLlama.value && historyController.llamaChatHistory.isEmpty)
                      ? Center(
                          child: Text(
                            "No Chat History",
                            style: boldText.copyWith(color: Colors.black),
                          ),
                        )
                      : ListView.builder(
                          itemCount: historyController.llamaChatHistory.length,
                          itemBuilder: (context, index) {
                            final chat;
                            SlidableController slidableController = historyController.map[index] ?? SlidableController(this);
                            historyController.map[index] = slidableController;
                            if (chatController.isLlama.value) {
                              chat = historyController.llamaChatHistory[index];
                            } else {
                              chat = historyController.gemmaChatHistory[index];
                            }
                            return Slidable(
                              controller: slidableController,
                              endActionPane: ActionPane(
                                extentRatio: 0.3,
                                motion: const BehindMotion(),
                                children: [
                                  SlidableAction(
                                    onPressed: (v) {
                                      _showDeleteDialog(context, chat, chatController.isLlama.value);
                                    },
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(12.r),
                                      bottomRight: Radius.circular(12.r),
                                    ),
                                    backgroundColor: Colors.red,
                                    icon: Icons.delete,
                                  ),
                                ],
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  if (historyController.ifAnyDeleteButtonOpen()) {
                                    historyController.closeAllSlidable();
                                    return;
                                  }
                                  ChatController chatController = Get.find();

                                  List<Message> newMessages = [];
                                  List<Responses> responses = chat.responses;
                                  for (int i = 0; i < responses.length; i++) {
                                    String msg = '';
                                    debugPrint('Chat ID: ${chat.id}, responses: ${chat.responses.length}');
                                    for (var chunk in chat.responses[i].reply.split('\n')) {
                                      if (chunk.isNotEmpty) {
                                        try {
                                          final json = jsonDecode(chunk);
                                          msg += json['response'];
                                        } catch (e) {
                                          debugPrint('Error decoding JSON: $e');
                                        }
                                      }
                                    }
                                    newMessages.add(Message(
                                      text: responses[i].prompt ?? '',
                                      isUser: true,
                                    ));
                                    newMessages.add(Message(
                                      text: responses[i].reply ?? '',
                                      isUser: false,
                                    ));
                                  }
                                  chatController.llamaMessages.value = newMessages;
                                  currentSessionId = chat.sessionId;
                                  HomeController controller = Get.find();
                                  controller.changeTab(0);
                                  controller.update();
                                  Future.delayed(const Duration(milliseconds: 800), () {
                                    chatController.scrollToBottom();
                                  });
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(vertical: 5.h),
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? whiteColor
                                        : isMidnight
                                            ? midnightBoxColor
                                            : isNeutral
                                                ? neutralGreen
                                                : isOcean
                                                    ? oceanLight
                                                    : whiteColor,
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  padding: EdgeInsets.all(12.r),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          maxLines: 1,
                                          chat.responses.last.prompt,
                                          style: normalText.copyWith(
                                            color: isDark || isMidnight ? Colors.white : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ));
    });
  }

  @override
  Ticker createTicker(TickerCallback onTick) {
    return Ticker(onTick);
  }
}
