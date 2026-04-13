import 'package:flutter/material.dart';

class SavedRestaurantsScreen extends StatelessWidget {
  const SavedRestaurantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: SafeArea(
        child: Column(
          children: [
            // 1. 상단바 (맛집 저장 타이틀 + 검색 아이콘)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '맛집 저장',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Icon(Icons.search, size: 28),
                ],
              ),
            ),

            // 2. 메인 리스트 (스크롤 형식)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: 4, // 예시 아이템 개수
                itemBuilder: (context, index) {
                  return Container(
                    height: 180,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDF2FF), // 연한 파랑 배경
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        index == 0 ? '스크롤 형식' : '저장된 맛집 $index',
                        style: const TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}