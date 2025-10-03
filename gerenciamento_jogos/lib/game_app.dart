
import 'package:flutter/material.dart';
import 'package:gerenciamento_jogos/home_page.dart';

class GameApp extends StatelessWidget {
  const GameApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Video Game App',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepPurpleAccent,
        colorScheme: ColorScheme.dark(
          primary: Colors.deepPurpleAccent,        
        ),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
