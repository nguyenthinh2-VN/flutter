import 'package:flutter/material.dart';

void main() {
  runApp(const SimpleStringListApp());
}

class SimpleStringListApp extends StatelessWidget {
  const SimpleStringListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Danh Sách Chuỗi Ký Tự',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const SimpleStringListScreen(),
    );
  }
}

class SimpleStringListScreen extends StatelessWidget {
  const SimpleStringListScreen({super.key});

  static const List<String> items = [
    'Mục thứ nhất: Xin chào Flutter!',
    'Mục thứ hai: Lập trình di động đa nền tảng',
    'Mục thứ ba: Widget ListView trong Flutter',
    'Mục thứ tư: Thiết kế giao diện đẹp mắt',
    'Mục thứ năm: Quản lý trạng thái State Management',
    'Mục thứ sáu: Xử lý sự kiện người dùng',
    'Mục thứ bảy: Tương tác với API RESTful',
    'Mục thứ tám: Tối ưu hóa hiệu năng ứng dụng',
    'Mục thứ chín: Sử dụng thư viện Pub.dev',
    'Mục thứ mười: Hoàn thành bài tập Flutter Buổi 3',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📝 Danh Sách 10 Chuỗi Ký Tự'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: items.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.teal.shade100,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    items[index],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
