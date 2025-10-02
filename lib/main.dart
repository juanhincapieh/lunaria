import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'welcome_screen.dart';

void main() {
  runApp(const LunariaApp());
}

class LunariaApp extends StatelessWidget {
  const LunariaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lunaria',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        fontFamily: 'Roboto',
      ),

      // Pantalla inicial → Bienvenida
      home: const WelcomeScreen(),

      // Localización para soportar español e inglés (DatePicker, etc.)
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('es', 'ES'), // Español
        Locale('en', 'US'), // Inglés
      ],
    );
  }
}
