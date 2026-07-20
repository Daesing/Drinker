// lib/screens/brand_detail_screen.dart
import 'package:flutter/material.dart';
import 'tasting_note_screen.dart';

class BrandDetailScreen extends StatelessWidget {
  final String brandName;

  BrandDetailScreen({required this.brandName});

  // 💡 브랜드별 상세 설명 데이터 (예시로 맥캘란만 디테일하게 적어뒀습니다)
  String getBrandDescription() {
    if (brandName == '맥캘란') {
      return "스페이사이드를 대표하는 프리미엄 싱글몰트 위스키 브랜드입니다. 최고급 셰리 오크통을 고집하여 깊은 과일 향과 묵직한 바디감, 그리고 천연의 아름다운 호박색을 자랑하며 '위스키 계의 롤스로이스'라는 별명을 가지고 있습니다.";
    }
    return "$brandName 브랜드는 오랜 역사와 전통을 가진 대표적인 술 브랜드입니다. 전 세계 컬렉터들에게 큰 사랑을 받고 있습니다.";
  }

  // 💡 브랜드별 하위 시리즈(라인업) 임시 데이터
  List<Map<String, String>> getSeriesList() {
    if (brandName == '맥캘란') {
      return [
        {'version': '셰리 오크 12년', 'rating': '⭐ 4.5', 'comment': '셰리 위스키의 완벽한 정석.'},
        {'version': '더블 캐스크 15년', 'rating': '⭐ 4.7', 'comment': '부드러운 버터스카치와 단맛의 조화.'},
        {'version': '셰리 오크 18년', 'rating': '⭐ 4.9', 'comment': '설명이 필요 없는 궁극의 드림 위스키.'},
        {'version': '레어 캐스크', 'rating': '⭐ 4.6', 'comment': '풍부하고 독창적인 아로마의 향연.'},
      ];
    }
    return [
      {'version': '기본 라인 12년', 'rating': '⭐ 4.0', 'comment': '가장 대중적인 입문용 라인.'},
      {'version': '프리미엄 18년', 'rating': '⭐ 4.8', 'comment': '깊은 숙성치와 부드러운 목넘김.'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final seriesList = getSeriesList();

    return Scaffold(
      appBar: AppBar(
        title: Text(brandName, style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. 상단 브랜드 이미지 및 설명 영역
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            color: Colors.amber[50],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 임시 브랜드 로고/사진 영역
                Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.amber[900],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      brandName,
                      style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 4),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                // 설명 텍스트
                Text(
                  getBrandDescription(),
                  style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.5),
                ),
              ],
            ),
          ),
          
          Divider(height: 1),

          // 2. 하단 시리즈 목록 타이틀
          Padding(
            padding: const EdgeInsets.only(left: 20.0, top: 20.0, bottom: 10.0),
            child: Text(
              '📦 보유 중인 시리즈 라인업',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // 3. 시리즈 리스트 뷰 (남은 공간을 꽉 채우도록 Expanded 사용)
          Expanded(
            child: ListView.builder(
              itemCount: seriesList.length,
              itemBuilder: (context, index) {
                final item = seriesList[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(12),
                    leading: CircleAvatar(
                      backgroundColor: Colors.amber[100],
                      child: Icon(Icons.wine_bar, color: Colors.amber[900]),
                    ),
                    title: Text(
                      '$brandName ${item['version']}',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4),
                        Text(item['comment']!, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                        SizedBox(height: 4),
                        Text(item['rating']!, style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.grey),
                    onTap: () {
                      // 시리즈 클릭 시 예전의 상세 테이스팅 노트 화면으로 이동!
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => TastingNoteScreen()),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}