import 'package:flutter/material.dart';
import 'welcome_screen.dart';

void main() {
  runApp(const LunariaApp());
}

class LunariaApp extends StatelessWidget {
  const LunariaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lunaria',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE07A7A), // Rosado principal
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}
