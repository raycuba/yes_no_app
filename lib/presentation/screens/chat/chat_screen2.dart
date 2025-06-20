import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat2/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat2/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box2.dart';

class ChatScreen2 extends StatelessWidget {
  const ChatScreen2({super.key});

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
        title: Text('Chat Screen 2'),
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final chatProvider = context.watch<ChatProvider>(); //obtengo el provider

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0,),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController, //controlador para el scroll
                itemCount: chatProvider.messagesList.length, //cantidad de mensajes
                itemBuilder: (context, index) {
                  final message = chatProvider.messagesList[index]; //obtengo el mensaje del provider
                  return (message.fromWho == FromWho.me) //dibujo el mensaje dependiendo de quien lo haya enviado
                    ? MyMessageBubble(message: message.text) 
                    : HerMessageBubble(message: message.text, imageUrl: message.imageUrl ?? ''); //si no tiene imagen, le paso un string vacio
                }
              ),
            ),
            const SizedBox(height: 10.0,),
            MessageFieldBox2(onValue: (value) => chatProvider.sendMessage(value),), //caja de texto para enviar mensajes
          ],
        ),
      ),
    );
  }
}