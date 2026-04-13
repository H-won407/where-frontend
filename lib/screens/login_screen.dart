import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/login_page_screen.dart';
import 'package:flutter_application_1/screens/signup_page_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '로그인이 필요합니다',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text('어디가지의 모든 서비스를 이용하려면\n로그인 해주세요.', textAlign: TextAlign.center),
            const SizedBox(height: 30),
            
            // 1. 로그인 버튼
            ElevatedButton(
              onPressed: () {
                // ★ 클릭 시 실제 로그인 입력 페이지로 이동
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              }, 
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A5AE0),
                minimumSize: const Size(200, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('로그인', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 12),
            
            // 2. 회원가입 버튼
            OutlinedButton(
              onPressed: () {
                // ★ 클릭 시 회원가입 입력 페이지로 이동
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignUpPage()),
                );
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(200, 50),
                side: const BorderSide(color: Color(0xFF6A5AE0)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('회원가입', style: TextStyle(color: Color(0xFF6A5AE0))),
            ),
          ],
        ),
      ),
    );
  }
}