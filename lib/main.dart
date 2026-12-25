import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ReadingLogApp());
}

class ReadingLogApp extends StatelessWidget {
  const ReadingLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'บันทึกการอ่าน',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}
