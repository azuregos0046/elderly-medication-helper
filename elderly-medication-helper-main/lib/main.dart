import 'package:flutter/material.dart';

class MedicationResultPage extends StatelessWidget {
  final String rawOcrText;

  const MedicationResultPage({super.key, required this.rawOcrText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Medication Result')),
      body: Center(child: Text(rawOcrText)),
    );
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '長者智慧用藥管理',
      debugShowCheckedModeBanner: false, // 隱藏右上角的 Debug 標籤
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true, // 確保啟用 Material 3，按鈕樣式才會正確
      ),
      // 📌 讓 App 一啟動就直接把這串模擬藥袋文字餵給你的 AI 頁面
      home: const MedicationResultPage(
        rawOcrText: "台大醫院 門診藥袋 乙醯胺酚 Acetaminophen 500mg 飯後服用 一次一顆 一天三次 發燒頭痛時吃",
      ),
    );
  }
}