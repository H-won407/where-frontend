// lib/screens/icon_screen.dart
import 'package:flutter/material.dart';

// ★ main.dart가 아니므로 main() 함수는 삭제했습니다.

// ★ 클래스 이름을 CategoryListScreen으로 변경
class CategoryListScreen extends StatefulWidget {
  const CategoryListScreen({super.key});

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  int _currentIndex = 0; // 하단 탭 바 선택 인덱스

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. 상단바 (Search, Logo, Tabs)
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(130.0), // 상단바 영역 높이
        child: Container(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Logo & Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    // 로고 'eodiga'
                    Text(
                      'eodiga',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[800], // 보라/파랑색
                      ),
                    ),
                    const SizedBox(width: 16),
                    // 검색창
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '어디에 계신가요 ?',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            const Icon(Icons.search, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // 카테고리 탭 (전체, 당일 예약, 온라인 예약)
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('전체', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('당일 예약'),
                  Text('온라인 예약'),
                  // 키보드 아이콘 (실제 아이콘이 없으므로 임시 아이콘 사용)
                  Icon(Icons.keyboard_outlined, size: 28),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
      // 2. 메인 콘텐츠 (슬라이드 영역)
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // 첫 번째 슬라이드 (임시)
            const SlideCard(),
            const SizedBox(height: 20),
            // 두 번째 슬라이드 (임시)
            const SlideCard(),
            const SizedBox(height: 20),
          ],
        ),
      ),
      // 3. 하단 탭 바
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(bottom: 20, top: 10, left: 16, right: 16), // 앱 배경색과 구분
        color: const Color(0xFFF2F2F2),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20), // 하단 탭 배경 둥글게
          child: Container(
            color: const Color(0xFFE0E6FD), // 하단 탭 배경색 (연한 파랑)
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              backgroundColor: Colors.transparent, // 컨테이너 색상을 따름
              elevation: 0,
              selectedItemColor: Colors.blue[900],
              unselectedItemColor: Colors.black87,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
              type: BottomNavigationBarType.fixed, // 4개 이상 탭을 위해 필수
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home, size: 20), // 아이콘 크기 조정
                  label: '홈',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.save, size: 20),
                  label: '저장',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.location_on, size: 20),
                  label: '내 주변',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.receipt_long, size: 20),
                  label: '주문내역',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person, size: 20),
                  label: 'my',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 슬라이드 영역 (임시)
class SlideCard extends StatelessWidget {
  const SlideCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EAF6), // 연한 파랑 배경
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Center(
        child: Text(
          '슬라이드 형식',
          style: TextStyle(fontSize: 18, color: Colors.black),
        ),
      ),
    );
  }
}