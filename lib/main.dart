import 'package:flutter/material.dart';
import 'aboutme.dart';

void main() {
  runApp(const KaylaProfileApp());
}

class KaylaProfileApp extends StatelessWidget {
  const KaylaProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kayla Putri Maharani Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        useMaterial3: true,
      ),
      home: const AboutMeScreen(),
    );
  }
}
