import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/HomeScreen.dart';
import 'package:flutter_application_1/screens/order_history_screen.dart';
import 'package:flutter_application_1/screens/saved_restaurants_screen.dart';
import 'package:flutter_application_1/screens/my_page_screen.dart';
import 'package:flutter_application_1/screens/login_screen.dart';

void main() {
  runApp(const EodigaApp());
}

class EodigaApp extends StatelessWidget {
  const EodigaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eodiga',
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF2F2F2)),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0; // 현재 선택된 탭 인덱스
  bool isLoggedIn = false; // ★ 상태 변수는 여기에 있어야 합니다.

  @override
  Widget build(BuildContext context) {
    // ★ 탭별로 보여줄 화면들 리스트 (개수를 5개로 맞춤)
    final List<Widget> _screens = [
      const HomeScreen(),             // 0: 홈
      const SavedRestaurantsScreen(), // 1: 찜
      const Center(child: Text('내 주변 화면')), // 2: 내 주변
      const SizedBox(),               // 3: 주문내역 (Navigator로 띄울 자리)
      // 4: my 탭 - 로그인 여부에 따라 화면 결정
      isLoggedIn ? const MyPageScreen() : const LoginScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
        color: const Color(0xFFF2F2F2),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            color: const Color(0xFFE0E6FD),
            child: BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) {
                if (index == 3) {
                  // 주문내역은 하단바를 덮으며 새로 띄움
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OrderHistoryScreen(),
                    ),
                  );
                } else {
                  // 나머지 탭들은 인덱스 변경
                  setState(() {
                    _selectedIndex = index;
                  });
                }
              },
              backgroundColor: Colors.transparent,
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.blue[900],
              unselectedItemColor: Colors.black54,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
                BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: '찜'),
                BottomNavigationBarItem(icon: Icon(Icons.location_on), label: '내 주변'),
                BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: '주문내역'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'my'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}