// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  final TextEditingController _distanceCtrl = TextEditingController();
  final TextEditingController _trafficTimeCtrl = TextEditingController();

  double _totalFare = 0.00;

  // แสดง SnackBar แจ้งเตือนสีแดงด้านล่าง
  void _showWarningSnackBar(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFFF44336),
        behavior: SnackBarBehavior.fixed,
        content: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Color(0xFFFFC107)),
            const SizedBox(width: 10),
            Text(
              message,
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }

  // ฟังก์ชันคำนวณค่าโดยสารตามอัตราก้าวหน้า
  void _calculateFare() {
    FocusScope.of(context).unfocus();

    String distText = _distanceCtrl.text.trim();
    String timeText = _trafficTimeCtrl.text.trim();

    if (distText.isEmpty || timeText.isEmpty) {
      _showWarningSnackBar('กรุณากรอกข้อมูลให้ครบถ้วน');
      return;
    }

    double? distance = double.tryParse(distText);
    double? trafficMinutes = double.tryParse(timeText);

    if (distance == null ||
        trafficMinutes == null ||
        distance < 0 ||
        trafficMinutes < 0) {
      _showWarningSnackBar('กรุณากรอกตัวเลขให้ถูกต้อง');
      return;
    }

    double fare = 0.0;

    if (distance > 0) {
      // กิโลเมตรแรก: 35 บาท
      fare += 35.0;

      // กิโลเมตรที่ 2–10 (ระยะทางช่วง 9 กม.): กิโลเมตรละ 6.50 บาท
      if (distance > 1) {
        double km = (distance > 10 ? 10 : distance) - 1;
        fare += km * 6.50;
      }

      // กิโลเมตรที่ 10–20 (ระยะทางช่วง 10 กม.): กิโลเมตรละ 7.00 บาท
      if (distance > 10) {
        double km = (distance > 20 ? 20 : distance) - 10;
        fare += km * 7.00;
      }

      // กิโลเมตรที่ 20–40 (ระยะทางช่วง 20 กม.): กิโลเมตรละ 8.00 บาท
      if (distance > 20) {
        double km = (distance > 40 ? 40 : distance) - 20;
        fare += km * 8.00;
      }

      // กิโลเมตรที่ 40–60 (ระยะทางช่วง 20 กม.): กิโลเมตรละ 8.50 บาท
      if (distance > 40) {
        double km = (distance > 60 ? 60 : distance) - 40;
        fare += km * 8.50;
      }

      // กิโลเมตรที่ 60–80 (ระยะทางช่วง 20 กม.): กิโลเมตรละ 9.00 บาท
      if (distance > 60) {
        double km = (distance > 80 ? 80 : distance) - 60;
        fare += km * 9.00;
      }

      // ระยะทางเกิน 80 กม. ขึ้นไป: กิโลเมตรละ 10.50 บาท
      if (distance > 80) {
        double km = distance - 80;
        fare += km * 10.50;
      }
    }

    // กรณีรถติด คิดนาทีละ 3.00 บาท
    fare += trafficMinutes * 3.00;

    setState(() {
      _totalFare = fare;
    });
  }

  // ฟังก์ชันรีเซ็ตค่าเมื่อกดปุ่มยกเลิก
  void _resetForm() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      _distanceCtrl.clear();
      _trafficTimeCtrl.clear();
      _totalFare = 0.00;
    });
  }

  @override
  void dispose() {
    _distanceCtrl.dispose();
    _trafficTimeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF6FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC107),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Taxi Fare',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Image.asset(
                'assets/images/taxi.png',
                width: 150,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'คำนวณค่าโดยสารแท็กซี่',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            // ช่องกรอกระยะทาง
            const Text(
              'ระยะทาง (กิโลเมตร) 🛣️',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _distanceCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'กรุณากรอกระยะทาง',
                hintStyle: const TextStyle(color: Colors.black45, fontSize: 14),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // ช่องกรอกเวลารถติด
            const Text(
              'เวลารถติด (นาที) ⏰',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _trafficTimeCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'กรุณากรอกเวลารถติด',
                hintStyle: const TextStyle(color: Colors.black45, fontSize: 14),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ปุ่มคำนวณค่าโดยสาร
            ElevatedButton(
              onPressed: _calculateFare,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFC107),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 2,
              ),
              child: const Text(
                'คำนวณค่าโดยสาร',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),

            // ปุ่มยกเลิก
            ElevatedButton(
              onPressed: _resetForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9E9E9E),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 2,
              ),
              child: const Text(
                'ยกเลิก',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 22),

            // กล่องแสดงผลลัพธ์ค่าโดยสาร
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFCE8A6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'ค่าโดยสารแท็กซี่',
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _totalFare.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFF44336),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'บาท',
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
