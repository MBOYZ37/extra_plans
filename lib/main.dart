import 'package:flutter/material.dart';
import 'package:extra_plans/splashscreen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Extra Plans',
      home: SplashScreen(),
      );
  }
}
