import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

// เปลี่ยนจาก package:task_manager_app/... เป็น Relative Import
// เนื่องจาก main.dart อยู่ในโฟลเดอร์ lib/ อยู่แล้ว จึงอ้างอิงเข้าไปใน screens/ ได้เลย
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('th'); // เปิดใช้งานรูปแบบวันที่ภาษาไทย
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6A5AE0)),
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      ),
      home: const HomeScreen(),
    );
  }
}