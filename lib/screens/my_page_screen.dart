import 'package:flutter/material.dart';

class MyPageScreen extends StatelessWidget {
  const MyPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE), // 전체 배경색
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. 상단 타이틀 'My'
            Container(
              padding: const EdgeInsets.all(24.0),
              child: const Text(
                'My',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // 2. 프로필 영역 (중앙 박스)
            Container(
              width: double.infinity,
              height: 150,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  '프로필',
                  style: TextStyle(fontSize: 18, decoration: TextDecoration.underline),
                ),
              ),
            ),
            
            const SizedBox(height: 30),

            // 3. 리스트 메뉴 영역
            _buildMenuItem('내 리뷰 관리'),
            _buildMenuItem('my 저장 맛집'),
            _buildMenuItem('로그인 / 로그아웃'),
          ],
        ),
      ),
    );
  }

  // 메뉴 항목을 만드는 공통 위젯
  Widget _buildMenuItem(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.black12, width: 0.5),
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }
}