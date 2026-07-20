// lib/screens/category_screen.dart
import 'package:flutter/material.dart';
import 'drink_list_screen.dart';

class CategoryScreen extends StatelessWidget {
  // 카테고리 데이터 정의 (카테고리 이름과 아이콘, 색상 세트)
  final List<Map<String, dynamic>> categories = [
    {'name': '위스키', 'icon': Icons.local_bar, 'color': Colors.amber[800]},
    {'name': '와인', 'icon': Icons.wine_bar, 'color': Colors.purple[700]},
    {'name': '사케', 'icon': Icons.rice_bowl, 'color': Colors.blueGrey[600]},
    {'name': '기타', 'icon': Icons.liquor, 'color': Colors.grey[700]},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Drinker - 나만의 술 도감', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.amber[900],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 가로에 버튼 2개 배치
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final cat = categories[index];
            return GestureDetector(
              onTap: () {
                // 💡 [화면 전환] 클릭한 카테고리 이름을 가지고 목록 화면으로 이동!
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DrinkListScreen(categoryName: cat['name']),
                  ),
                );
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                color: cat['color'],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(cat['icon'], size: 60, color: Colors.white),
                    SizedBox(height: 12),
                    Text(
                      cat['name'],
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}