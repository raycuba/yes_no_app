import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answer.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {

  final ScrollController chatScrollController = ScrollController();
  final GetYesNoAnswer getYesNoAnswer = GetYesNoAnswer();

  List<Message> messagesList = [
    Message(text: 'Hola', fromWho: FromWho.me),
    Message(text: 'Hola, ¿cómo estás?', fromWho: FromWho.her),
    Message(text: 'Bien, gracias. ¿Y tú?', fromWho: FromWho.me),
    Message(text: 'Todo bien, gracias por preguntar.', fromWho: FromWho.her),
    Message(text: '¿Qué tal tu día?', fromWho: FromWho.me),
    Message(text: 'Ha sido un buen día, he estado trabajando en un proyecto.', fromWho: FromWho.her),
    Message(text: 'Eso suena interesante. ¿De qué se trata?', fromWho: FromWho.me),
  ];

  Future<void> sendMessage(String text) async {
    if (text.isEmpty) return; // Si el texto está vacío, no se envía el mensaje
    messagesList.add(Message(text: text, fromWho: FromWho.me));

    if (text.endsWith('?')) {
      herResponse();
    }

    notifyListeners(); // Notifica a los widgets que dependen de este provider
    moveScrollToBottom(); // Mueve el scroll al final    
  }

  Future<void> herResponse() async {
    final herMessage = await getYesNoAnswer.getAnswer();

    messagesList.add(herMessage);
    notifyListeners(); // Notifica a los widgets que dependen de este provider
    moveScrollToBottom(); // Mueve el scroll al final        
  }

  Future moveScrollToBottom() async {
    await Future.delayed(const Duration(milliseconds: 100)); // Espera un poco para que el mensaje se dibuje

    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent, // Mueve el scroll al final
      duration: const Duration(milliseconds: 300), // Duración de la animación
      curve: Curves.easeOut, // Curva de la animación
    );
  }
}
