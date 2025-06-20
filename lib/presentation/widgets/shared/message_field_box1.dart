import 'package:flutter/material.dart';

class MessageFieldBox1 extends StatelessWidget {
  const MessageFieldBox1({super.key});


  @override
  Widget build(BuildContext context) {

    final textController = TextEditingController();

    final focusNode = FocusNode();

    final outlineInputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12.0)),
      borderSide: BorderSide.none,
    ); 

    final outlineFocusedInputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12.0)),
      borderSide: BorderSide(
        color: Theme.of(context).colorScheme.primary,
        width: 2.0,
      ),
    );

    final inputDecoration = InputDecoration(
          filled: true,
          fillColor: Theme.of(context).colorScheme.primaryContainer,
          hintText: 'End you message with "??"',
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
          enabledBorder: outlineInputBorder,
          focusedBorder: outlineFocusedInputBorder,
          suffixIcon: IconButton(
            icon: Icon(Icons.send),
            onPressed: () {
              // Handle send button press
              final textValue = textController.text; // Get the text value from the controller
              print('Send button pressed: $textValue');
              textController.clear(); // Clear the text field after sending
            },
          ),
        );

    return TextFormField(
      controller: textController, // Controller to manage the text input
      focusNode: focusNode, // Focus node to manage focus state
      onTapOutside: (event) => focusNode.unfocus(), // Unfocus when tapping outside
      decoration: inputDecoration,
      onFieldSubmitted: (value) {
        // Handle message sending logic here
        print('Message sent: $value');
        textController.clear(); // Clear the text field after sending
        focusNode.requestFocus(); // Request focus back to the text field
      },
    );
  }
}