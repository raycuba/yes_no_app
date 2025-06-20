import 'dart:math';

import 'package:flutter/material.dart';
import 'package:yes_no_app/presentation/widgets/chat1/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat1/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box1.dart';

class ChatScreen1 extends StatelessWidget {
  const ChatScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuNhTZJTtkR6b-ADMhmzPvVwaLuLdz273wvQ&s',
            ),
          ),
        ),
        title: Text('Chat Screen 1'),
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {

  //a private function to generate a random text message with 10->100 characters
  String _generateRandomMessage() {
    final random = Random();
    final length = random.nextInt(91) + 10; // 10 to 100 characters
    const characters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    return List.generate(length, (index) => characters[random.nextInt(characters.length)]).join();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0,),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) {
                  return (index % 2 == 0) ? MyMessageBubble(
                    message: _generateRandomMessage(), 
                  ) : HerMessageBubble(
                    message: _generateRandomMessage(), 
                  );
                },
              ),
            ),
            const SizedBox(height: 10.0,),
            MessageFieldBox1(), //caja de texto para enviar mensajes
          ],
        ),
      ),
    );
  }
}