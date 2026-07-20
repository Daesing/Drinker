// lib/main.dart
import 'package:flutter/material.dart';
import 'package:drinker/screens/intro_screen.dart'; // 💡 인트로 화면 임포트!

void main() => runApp(DrinkerApp());

class DrinkerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Drinker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: IntroScreen(), // 💡 시작 화면을 인트로 화면으로 설정!
    );
  }
}