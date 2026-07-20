// lib/screens/drink_list_screen.dart
import 'package:flutter/material.dart';
import 'brand_detail_screen.dart'; // 💡 새로 만들 상세 화면 임포트

class DrinkListScreen extends StatelessWidget {
  final String categoryName;

  DrinkListScreen({required this.categoryName});

  // 💡 해당 카테고리에 속한 '대표 브랜드' 목록 임시 데이터
  final List<Map<String, String>> dummyBrands = [
    {'name': '맥캘란', 'origin': '스코틀랜드 (싱글몰트)'},
    {'name': '발베니', 'origin': '스코틀랜드 (싱글몰트)'},
    {'name': '글렌피딕', 'origin': '스코틀랜드 (싱글몰트)'},
    {'name': '와일드 터키', 'origin': '미국 (버번)'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$categoryName 브랜드 목록', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 가로 3개 배치
            crossAxisSpacing: 10,
            mainAxisSpacing: 15,
            childAspectRatio: 0.8,
          ),
          itemCount: dummyBrands.length,
          itemBuilder: (context, index) {
            final brand = dummyBrands[index];
            return GestureDetector(
              onTap: () {
                // 💡 [브랜드 클릭 시] 브랜드 상세 설명 & 시리즈 화면으로 이동!
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BrandDetailScreen(brandName: brand['name']!),
                  ),
                );
              },
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.amber[50],
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.amber[300]!, width: 2),
                      ),
                      child: Center(
                        // 브랜드 글자의 첫 글자를 따서 임시 아이콘처럼 보여줍니다 (예: '맥', '발')
                        child: Text(
                          brand['name']!.substring(0, 1),
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.amber[900]),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    brand['name']!,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Text(
                    brand['origin']!,
                    style: TextStyle(color: Colors.grey[600], fontSize: 10),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}