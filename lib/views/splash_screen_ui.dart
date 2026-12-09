// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:flutter/material.dart';
import 'taxi_fare_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const TaxiFareUi()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF6FC),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              const Spacer(flex: 3),
              // โลโก้รถแท็กซี่
              Image.asset(
                'assets/images/taxi.png',
                width: 150,
              ),
              const SizedBox(height: 20),
              const Text(
                'Taxi Fare Calculator',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5FA8FF),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'คำนวณค่าโดยสารแท็กซี่',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF5FA8FF),
                ),
              ),
              const SizedBox(height: 30),
              const CircularProgressIndicator(
                color: Color(0xFFFFC107),
              ),
              const Spacer(flex: 2),
              // ส่วนข้อมูลผู้พัฒนา (เปลี่ยนรูปและชื่อตรงนี้)
              const CircleAvatar(
                radius: 42,
                backgroundColor: Color(0xFFE0E0E0),
                backgroundImage: AssetImage('assets/images/profile.png'),
              ),
              const SizedBox(height: 12),
              const Text(
                'พัฒนาโดย',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const Text(
                '6952710001 โกศล คบขุนทด',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
