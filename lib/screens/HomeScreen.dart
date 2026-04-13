// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/icon_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5FC),
      body: SafeArea(
        child: Column(
          children: [
            // 上段 바 영역
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      children: [
                        TextSpan(text: 'eod', style: TextStyle(color: Color(0xFF6A5AE0))),
                        TextSpan(text: 'i', style: TextStyle(color: Color(0xFFFF8C00))),
                        TextSpan(text: 'ga', style: TextStyle(color: Color(0xFF6A5AE0))),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: const Text('어디에 계신가요 ?', style: TextStyle(color: Colors.black54)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.search, color: Colors.black54, size: 28),
                ],
              ),
            ),

            // 추천 배너 영역
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              width: double.infinity,
              height: 200,
              color: const Color(0xFFE3E8F8),
              child: const Center(
                child: Text('추천 배너 등', style: TextStyle(fontSize: 18, color: Colors.black87)),
              ),
            ),

            // ★ 카테고리 버튼 영역 (수정됨)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // context를 넘겨주도록 수정
                  _buildCategoryItem(context, '양식'), 
                  _buildCategoryItem(context, '일식'),
                  _buildCategoryItem(context, '한식'),
                  _buildCategoryItem(context, '술집'),
                  _buildCategoryItem(context, '데이트'),
                ],
              ),
            ),

            const Spacer(),

            // 하단 네비게이션 바
            // Container(
            //   margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
            //   padding: const EdgeInsets.symmetric(vertical: 16),
            //   decoration: BoxDecoration(
            //     color: const Color(0xFFDEE4FB),
            //     borderRadius: BorderRadius.circular(20),
            //   ),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceAround,
            //     children: const [
            //       Text('홈', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
            //       Text('저장', style: TextStyle(color: Colors.black54)),
            //       Text('내 주변', style: TextStyle(color: Colors.black54)),
            //       Text('주문내역', style: TextStyle(color: Colors.black54)),
            //       Text('my', style: TextStyle(color: Colors.black54)),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  // ★ 반복되는 카테고리 아이템을 만드는 함수 (수정됨)
  // 클릭 이벤트를 위해 context를 매개변수로 받습니다.
  Widget _buildCategoryItem(BuildContext context, String title) {
    return GestureDetector(
      onTap: () {
        // ★★★ 카테고리를 누르면 CategoryListScreen으로 이동! ★★★
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CategoryListScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black12),
        ),
        child: Text(title, style: const TextStyle(color: Colors.black87, fontSize: 14)),
      ),
    );
  }
}