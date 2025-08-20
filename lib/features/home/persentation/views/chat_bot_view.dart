import 'dart:developer';

import 'package:dartz/dartz.dart' as dartz;
import 'package:flutter/material.dart';
import 'package:movies_app/core/resources/api_constants.dart';
import 'package:movies_app/core/service/http_service.dart';

class ChatBotView extends StatefulWidget {
  const ChatBotView({super.key});

  @override
  State<ChatBotView> createState() => _ChatBotViewState();
}

List<Map<String, String>> messages = [];

class _ChatBotViewState extends State<ChatBotView> {
  void askGemini(String prompt) async {
    setState(() {
      messages.add({'role': 'user', 'text': prompt});
    });
    HttpService httpService = HttpService();
    dartz.Either<String, Map<String, dynamic>> chatBotResponse =
        await httpService.chatBot(ApiConstants.giminiEndPoint, prompt);

    chatBotResponse.fold((error) => log('❌ Error: $error'), (json) {
      final reply = json['candidates'][0]['content']['parts'][0]['text'];
      log('🤖 Gemini: $reply');
      setState(() {
        messages.add({'role': 'bot', 'text': reply});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController askController = TextEditingController();
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  final isUser = message['role'] == 'user';
                  return Align(
                    alignment:
                        isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(12),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.7,
                      ),
                      decoration: BoxDecoration(
                        color: isUser ? Color(0xFF09FACA) : Colors.grey[800],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        message['text'] ?? '',
                        style: TextStyle(
                          color: isUser ? Colors.black : Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: TextFormField(
                  controller: askController,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 60,
                      horizontal: 15,
                    ),
                    hintText: "Ask here ...",
                    hintStyle: TextStyle(color: Colors.white, fontSize: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Color(0xFF09FACA)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: Color(0xFF09FACA),
                        width: 2,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.send, color: Colors.white, size: 30),
                      onPressed: () {
                        String input = askController.text.trim();
                        if (input.isNotEmpty) {
                          askGemini(input);
                        }
                        setState(() {
                          input = "";
                        });
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
