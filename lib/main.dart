import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

const primaryColor = Color(0xFF1CA7A6);

void main() {
  runApp(const TipidTrackerApp());
}

class TipidTrackerApp extends StatelessWidget {
  const TipidTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}