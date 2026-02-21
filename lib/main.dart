import 'package:flutter/material.dart';
import 'package:web_afra_test/feature/anatomy/presentation/screen/anatomy_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Human Anatomy App',
      darkTheme: ThemeData.dark().copyWith(scaffoldBackgroundColor: const Color(0xFF1A1A2E)),
      theme: ThemeData.light(),
      home: AnatomyScreen(),
    );
  }
}