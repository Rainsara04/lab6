import 'package:flutter/material.dart';
import 'package:lab6/page/SecondPage.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  // Controllers สำหรับรับค่าต่างๆ
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  // ตัวแปรสำหรับเพศ
  String selectedGender = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("กรอกข้อมูลสุขภาพ"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        // ใช้ ScrollView เผื่อคีย์บอร์ดบัง
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // --- ส่วนกรอกชื่อ ---
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "ชื่อ (Name)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _lastnameController,
                decoration: const InputDecoration(
                  labelText: "นามสกุล (Lastname)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // --- ส่วนเลือกเพศ (FilterChip) ---
              const Text(
                "เพศ (Gender)",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FilterChip(
                    label: const Text('ชาย (Male)'),
                    selected: selectedGender == "Male",
                    onSelected: (bool value) {
                      setState(() {
                        selectedGender = value ? "Male" : "";
                      });
                    },
                    checkmarkColor: Colors.blue,
                  ),
                  const SizedBox(width: 10),
                  FilterChip(
                    label: const Text('หญิง (Female)'),
                    selected: selectedGender == "Female",
                    onSelected: (bool value) {
                      setState(() {
                        selectedGender = value ? "Female" : "";
                      });
                    },
                    checkmarkColor: Colors.pink,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // --- ส่วนตัวเลข (อายุ, สูง, หนัก) ---
              TextField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "อายุ (ปี)",
                  prefixIcon: Icon(Icons.cake),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "ส่วนสูง (cm)",
                  prefixIcon: Icon(Icons.height),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "น้ำหนัก (kg)",
                  prefixIcon: Icon(Icons.monitor_weight),
                ),
              ),
              const SizedBox(height: 30),

              // --- ปุ่มกดไปหน้าคำนวณ ---
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('คำนวณผลลัพธ์ (Next)'),
                onPressed: () {
                  // แปลงค่าก่อนส่ง (ป้องกัน Error ถ้า user ไม่กรอก)
                  int age = int.tryParse(_ageController.text) ?? 0;
                  double height = double.tryParse(_heightController.text) ?? 0;
                  double weight = double.tryParse(_weightController.text) ?? 0;

                  // ตรวจสอบว่ากรอกครบไหม
                  if (selectedGender.isEmpty ||
                      age == 0 ||
                      height == 0 ||
                      weight == 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'กรุณากรอกข้อมูลให้ครบทุกช่อง และเลือกเพศ',
                        ),
                      ),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SecondPage(
                        name: _nameController.text,
                        lastname: _lastnameController.text,
                        age: age,
                        height: height,
                        weight: weight,
                        gender: selectedGender,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
