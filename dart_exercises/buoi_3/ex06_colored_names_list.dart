import 'package:flutter/material.dart';

void main() {
  runApp(const ColoredNamesApp());
}

class ColoredNamesApp extends StatelessWidget {
  const ColoredNamesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Danh Sách Tên Phân Loại Màu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ColoredNamesScreen(),
    );
  }
}

class ColoredNamesScreen extends StatelessWidget {
  const ColoredNamesScreen({super.key});

  static const List<String> names = [
    'An',
    'Bình',
    'Anh Tuấn',
    'Cường',
    'Ánh',
    'Dương',
    'Alexander',
    'Emil',
    'Alice',
    'Phương',
    'Arthur',
    'Gia Hân',
    'Albert',
    'Hoàng',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎨 Danh Sách Tên (A = Xanh, Còn lại = Đỏ)'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.blue.shade50,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    Icon(Icons.circle, color: Colors.green, size: 14),
                    SizedBox(width: 6),
                    Text('Bắt đầu bằng chữ A/Á/À/Ả/Ã/Ạ'),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.circle, color: Colors.red, size: 14),
                    SizedBox(width: 6),
                    Text('Tên khác'),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: names.length,
              itemBuilder: (context, index) {
                final name = names[index];
                // Kiểm tra tên bắt đầu bằng chữ 'A' hoặc 'a' (kể cả tiếng Việt như Á, À...)
                final startsWithA = name.trim().toUpperCase().startsWith('A') ||
                    name.trim().toUpperCase().startsWith('Á') ||
                    name.trim().toUpperCase().startsWith('À') ||
                    name.trim().toUpperCase().startsWith('Ả') ||
                    name.trim().toUpperCase().startsWith('Ã') ||
                    name.trim().toUpperCase().startsWith('Ạ');

                final color = startsWithA ? Colors.green : Colors.red;

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: color.withOpacity(0.15),
                      child: Text(
                        name.substring(0, 1).toUpperCase(),
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                    trailing: Icon(
                      startsWithA ? Icons.check_circle : Icons.cancel,
                      color: color,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
