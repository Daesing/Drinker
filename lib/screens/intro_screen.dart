// lib/screens/intro_screen.dart
import 'dart:async'; // 💡 타이머(Timer) 기능 사용을 위한 라이브러리
import 'package:flutter/material.dart';
import 'category_screen.dart'; // 이동할 로비(카테고리) 화면 임포트

class IntroScreen extends StatefulWidget {
  @override
  _IntroScreenState createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  void initState() {
    super.initState();
    
    // ⏱️ 2.5초 후에 다음 화면(로비)으로 이동하는 타이머 설정
    Timer(Duration(milliseconds: 2500), () {
      // Navigator.pushReplacement를 쓰면 뒤로가기를 눌렀을 때 다시 인트로 화면으로 돌아오지 않고 앱이 꺼집니다.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => CategoryScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 위스키가 생각나는 깊고 분위기 있는 어두운 배경색
      backgroundColor: Color(0xFF1E1E24), 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🥃 1. 술과 잔 아이콘 (서서히 나타나는 페이드 효과 주면 더 이쁩니다)
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.amber[900]!.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.local_bar_rounded, // 💡 술잔 모양 아이콘
                size: 100,
                color: Colors.amber[600],
              ),
            ),
            SizedBox(height: 24),
            
            // 2. 앱 타이틀
            Text(
              'DRINKER',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 6, // 자간을 넓혀서 세련된 느낌 주기
              ),
            ),
            SizedBox(height: 8),
            
            // 3. 서브 슬로건
            Text(
              '나만의 작은 술 도감',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[400],
                letterSpacing: 2,
              ),
            ),
            
            SizedBox(height: 60),
            // 4. 로딩 중을 나타내는 작은 인디케이터
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.amber[600]!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}