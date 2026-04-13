import 'package:flutter/material.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // ★ 뒤로가기 아이콘과 기능 추가
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            // 이 명령어가 실행되면 '주문내역' 창이 닫히고 
            // 아래에 있던 '하단 바가 포함된 메인 화면'이 다시 나타납니다.
            Navigator.pop(context);
          },
        ),
        title: const Text(
          '주문 내역',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: const Center(
        child: Text("여기에 주문 내역 리스트 코드를 넣으세요"),
      ),
    );
  }
}