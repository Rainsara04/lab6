import 'package:flutter/material.dart';

class SecondPage extends StatefulWidget {
  final String name;
  final String lastname;
  final int age;
  final double height;
  final double weight;
  final String gender;

  const SecondPage({
    super.key,
    required this.name,
    required this.lastname,
    required this.age,
    required this.height,
    required this.weight,
    required this.gender,
  });

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  double bmiResult = 0;
  double bmrResult = 0;
  String bmiCategory = "";
  Color statusColor = Colors.grey; // สีสถานะ (ใช้เฉพาะกราฟฟิกด้านใน)

  @override
  void initState() {
    super.initState();
    calculateResults();
  }

  void calculateResults() {
    setState(() {
      double heightM = widget.height / 100;
      bmiResult = widget.weight / (heightM * heightM);

      if (bmiResult < 18.5) {
        bmiCategory = "น้ำหนักน้อย / ผอม";
        statusColor = Colors.blue;
      } else if (bmiResult < 22.9) {
        bmiCategory = "ปกติ (สมส่วน)";
        statusColor = Colors.green;
      } else if (bmiResult < 24.9) {
        bmiCategory = "ท้วม / โรคอ้วนระดับ 1";
        statusColor = Colors.orange;
      } else if (bmiResult < 29.9) {
        bmiCategory = "อ้วน / โรคอ้วนระดับ 2";
        statusColor = Colors.deepOrange;
      } else {
        bmiCategory = "อ้วนมาก / โรคอ้วนระดับ 3";
        statusColor = Colors.red;
      }

      if (widget.gender == "Male") {
        bmrResult =
            (10 * widget.weight) +
            (6.25 * widget.height) -
            (5 * widget.age) +
            5;
      } else {
        bmrResult =
            (10 * widget.weight) +
            (6.25 * widget.height) -
            (5 * widget.age) -
            161;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // ดึงสีหลักของแอพมาใช้ (สีม่วงแบบเดียวกับหน้าแรก)
    final Color themeColor = Theme.of(context).colorScheme.inversePrimary;

    return Scaffold(
      appBar: AppBar(
        title: const Text("ผลลัพธ์สุขภาพ (Result)"),
        backgroundColor: themeColor, // ใช้สีเดียวกับหน้าแรก
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // ข้อมูลผู้ใช้
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.person,
                        size: 50,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${widget.name} ${widget.lastname}",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "เพศ: ${widget.gender} | อายุ: ${widget.age} ปี",
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // กล่องแสดง BMI (สียังเปลี่ยนตามสุขภาพเพื่อให้ดูผลง่าย)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: statusColor,
                    width: 3,
                  ), // ขอบสีตามสุขภาพ
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      "ค่าดัชนีมวลกาย (BMI)",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      bmiResult.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                    Text(
                      bmiCategory,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // กล่องแสดง BMR
              Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.orangeAccent,
                    child: Icon(
                      Icons.local_fire_department,
                      color: Colors.white,
                    ),
                  ),
                  title: const Text("อัตราการเผาผลาญ (BMR)"),
                  trailing: Text(
                    "${bmrResult.toStringAsFixed(0)} kcal",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ปุ่มกด (สีเดียวกับ Theme หลัก)
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.refresh),
                label: const Text("คำนวณใหม่"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  // ไม่ต้องกำหนดสี backgroundColor ระบบจะใช้สี Theme (ม่วง) อัตโนมัติ
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
