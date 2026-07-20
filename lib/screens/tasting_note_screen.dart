// lib/screens/tasting_note_screen.dart
import 'dart:io';
import 'dart:typed_data'; // 💡 웹 이미지 바이트 처리를 위한 라이브러리
import 'package:flutter/foundation.dart'; // 💡 kIsWeb(웹 환경 체크)을 위한 라이브러리
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; 

class TastingNoteScreen extends StatefulWidget {
  @override
  _TastingNoteScreenState createState() => _TastingNoteScreenState();
}

class _TastingNoteScreenState extends State<TastingNoteScreen> {
  String selectedCategory = '위스키';
  double bodyRating = 3.0; 
  double sweetRating = 3.0; 
  final commentController = TextEditingController(); 

  File? _selectedImage; // 모바일(스마트폰)용 사진 변수
  Uint8List? _webImage; // 크롬(웹) 테스트용 사진 변수

  // 📸 이미지 선택 함수 (웹/모바일 분기 처리)
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      if (kIsWeb) {
        // 크롬 브라우저 환경일 때
        final bytes = await image.readAsBytes();
        setState(() {
          _webImage = bytes;
          _selectedImage = File(image.path);
        });
      } else {
        // 실제 스마트폰(안드로이드/iOS) 환경일 때
        setState(() {
          _selectedImage = File(image.path);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Drinker - 나만의 술 도감', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // 1. 카테고리 선택 드롭다운
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                child: DropdownButton<String>(
                  value: selectedCategory,
                  isExpanded: true,
                  underline: SizedBox(), 
                  items: ['위스키', '사케', '와인', '기타'].map((String value) {
                    return DropdownMenuItem<String>(value: value, child: Text(value, style: TextStyle(fontSize: 16)));
                  }).toList(),
                  onChanged: (newValue) => setState(() => selectedCategory = newValue!),
                ),
              ),
            ),
            SizedBox(height: 16),

            // 2. 사진 등록 영역 (클릭 시 갤러리 연동)
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[400]!),
                ),
                child: _webImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.memory(_webImage!, fit: BoxFit.cover, width: double.infinity),
                      )
                    : _selectedImage != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(_selectedImage!, fit: BoxFit.cover, width: double.infinity),
                          )
                        : Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_a_photo, size: 50, color: Colors.amber[800]),
                                SizedBox(height: 8),
                                Text('술 라벨 사진을 등록하세요', style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
              ),
            ),
            SizedBox(height: 20),
            
            // 3. 테이스팅 노트 슬라이더 (바디감)
            Text('⏱️ 바디감: ${bodyRating.toInt()}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Slider(
              value: bodyRating,
              min: 1, max: 5, divisions: 4,
              activeColor: Colors.amber[700],
              onChanged: (val) => setState(() => bodyRating = val),
            ),
            
            // 3. 테이스팅 노트 슬라이더 (당도)
            Text('🍯 당도: ${sweetRating.toInt()}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Slider(
              value: sweetRating,
              min: 1, max: 5, divisions: 4,
              activeColor: Colors.amber[700],
              onChanged: (val) => setState(() => sweetRating = val),
            ),
            SizedBox(height: 10),
            
            // 4. 개발자의 한 마디 입력창
            TextField(
              controller: commentController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: '개발자의 한 마디',
                hintText: '이 술은 누구와 어디서 마셨나요? 가성비는 어땠나요?',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 24),
            
            // 5. 임시 등록 버튼
            ElevatedButton(
              onPressed: () {
                print('--- 입력된 데이터 확인 ---');
                print('카테고리: $selectedCategory');
                print('바디감: ${bodyRating.toInt()}, 당도: ${sweetRating.toInt()}');
                print('한마디: ${commentController.text}');
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$selectedCategory 노트를 임시 저장했습니다!'))
                );
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('도감에 임시 등록', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            )
          ],
        ),
      ),
    );
  }
}