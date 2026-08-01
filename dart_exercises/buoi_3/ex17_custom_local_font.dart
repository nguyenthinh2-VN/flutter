import 'package:flutter/material.dart';

void main() {
  runApp(const CustomLocalFontApp());
}

class CustomLocalFontApp extends StatelessWidget {
  const CustomLocalFontApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Phông Chữ Tùy Chỉnh Cục Bộ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        // Áp dụng font gia đình chung cho toàn bộ ứng dụng (Theme Level)
        fontFamily: 'Roboto', 
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
          titleLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
          bodyLarge: TextStyle(fontSize: 16),
        ),
      ),
      home: const CustomLocalFontScreen(),
    );
  }
}

class CustomLocalFontScreen extends StatelessWidget {
  const CustomLocalFontScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🔤 Phông Chữ Tùy Chỉnh Cục Bộ'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: Colors.deepPurple.shade50,
              elevation: 3,
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Kiểu Chữ Toàn Ứng Dụng (App-wide Font)',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Tất cả văn bản trong ứng dụng này đang được áp dụng phông chữ cấu hình từ kho tài nguyên ThemeData (fontFamily).',
                      style: TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Ví Dụ Các Kiểu Chữ Vừa Thiết Kế:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              '1. Tiêu đề hiển thị Display Large',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
            const SizedBox(height: 8),
            const Text(
              '2. Đoạn văn bản nghiêng mô tả phong cách chữ chuẩn thiết kế Material Design 3.',
              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            const Text(
              '3. Văn bản in đậm thể hiện sự nổi bật của kiểu phông chữ.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}
