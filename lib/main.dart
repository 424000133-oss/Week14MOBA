import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const AxiomFoodmartApp());
}

class AxiomFoodmartApp extends StatelessWidget {
  const AxiomFoodmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Axiom Food Mart',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8FAF8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16834A),
          primary: const Color(0xFF16834A),
          secondary: const Color(0xFF8BC9A5),
          surface: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}