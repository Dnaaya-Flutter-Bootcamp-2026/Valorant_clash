
import 'package:flutter/material.dart';
import 'intro_screen.dart';


void main() {
  runApp(const ValorantClash());
}

class ValorantClash extends StatelessWidget {
  const ValorantClash({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Valorant Clash',

      ////////////////////////// theme //////////////////////////////////////
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF111111),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF4655),
          brightness: Brightness.dark,
        ),
      ),
      /////////////////////////////////////////////
      home: const IntroScreen(),
    );
  }
}
