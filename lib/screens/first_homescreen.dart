import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/HomeScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(milliseconds: 3000));
    if (!mounted) return;
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Center(
        child: Container(
          // MediaQuery 대신 BoxConstraints를 써서 안정적으로 크기를 잡습니다.
          constraints: const BoxConstraints(
            maxWidth: 400, // 최대 너비 제한
            maxHeight: 600, // 최대 높이 제한
          ),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
            border: Border.all(color: Colors.black12, width: 1),
          ),
          child: Center(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
                children: [
                  TextSpan(text: 'eod', style: TextStyle(color: Color(0xFF6A5AE0))),
                  TextSpan(text: 'i', style: TextStyle(color: Color(0xFFFF8C00))),
                  TextSpan(text: 'ga', style: TextStyle(color: Color(0xFF6A5AE0))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}