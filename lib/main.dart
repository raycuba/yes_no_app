import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/screens/chat/chat_screen1.dart';
import 'package:yes_no_app/presentation/screens/chat/chat_screen2.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => ChatProvider()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yes No App',

      debugShowCheckedModeBanner: false,

      theme: AppTheme(selectedColorIndex: 0).theme(),
      // theme: ThemeData(

      home: ChatScreen2(),

    );
  }
}

