import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/apis/api_constants/api_key_constants.dart';

class ConversationScreenController extends GetxController {

  final count = 0.obs;
  TextEditingController messageController = TextEditingController();
  RxList<ChatMessage> messages = <ChatMessage>[].obs;
  RxBool isLoading = false.obs;
  final storage = GetStorage();
  String userId = '';

  ScrollController scrollController = ScrollController();

  final String apiUrl = "https://api.bestie.study/besties/chat/send-message";


  RxInt tabIndex = 0.obs;
  void changeTab(int index){
    tabIndex.value = index;
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    final prefs = await SharedPreferences.getInstance();
      userId = prefs.getString(ApiKeyConstants.userId) ?? '';
    _loadMessages();
  }

  void _loadMessages() {
    final saved = storage.read<List>('chat_history');
    if (saved != null) {
      messages.assignAll(saved.map((e) => ChatMessage(
        sender: e['sender'],
        message: e['message'],
        promptNumber: e['prompt_number'],
        modeUsed: e['mode_used'],
      )));
    }
  }


  void scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _saveMessages() {
    storage.write('chat_history', messages.map((e) => e.toJson()).toList());
  }

  Future<void> sendMessage( int promptNumber) async {
    final userMsg = messageController.text.trim();
    if (userMsg.isEmpty) return;

    // Add user message immediately
    messages.add(ChatMessage(sender: 'user', message: userMsg));
    messageController.clear();
    isLoading.value = true;
    _saveMessages();

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: {
          "user_id": userId,
          "user_message": userMsg,
          "prompt_number": promptNumber.toString(),
        },
      );

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");
      print("Response Body: ${response.request}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        messages.add(ChatMessage.fromJson(data));
        scrollToBottom();
      } else {
        print("response.body ${response.body}");
        messages.add(ChatMessage(sender: 'bot', message: "Error: ${response.statusCode}"));
        scrollToBottom();
      }
    } catch (e) {
      messages.add(ChatMessage(sender: 'bot', message: "Network error: $e"));
      scrollToBottom();
    } finally {
      isLoading.value = false;
      _saveMessages();
      scrollToBottom();
    }
  }

  void clearChat() {
    messages.clear();
    storage.remove('chat_history');
  }

  void increment() => count.value++;
}

class ChatMessage {
  final String sender; // 'user' or 'bot'
  final String message;
  final String? promptNumber;
  final String? modeUsed;

  ChatMessage({
    required this.sender,
    required this.message,
    this.promptNumber,
    this.modeUsed,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      sender: 'bot',
      message: json['bot_reply'] ?? '',
      promptNumber: json['prompt_number']?.toString(),
      modeUsed: json['mode_used'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sender': sender,
      'message': message,
      'prompt_number': promptNumber,
      'mode_used': modeUsed,
    };
  }
}


