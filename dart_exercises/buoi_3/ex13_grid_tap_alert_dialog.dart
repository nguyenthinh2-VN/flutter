import 'package:flutter/material.dart';

void main() {
  runApp(const GridTapAlertDialogApp());
}

class GridTapAlertDialogApp extends StatelessWidget {
  const GridTapAlertDialogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Grid Tap AlertDialog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        useMaterial3: true,
      ),
      home: const GridTapAlertDialogScreen(),
    );
  }
}

class GridTapAlertDialogScreen extends StatelessWidget {
  const GridTapAlertDialogScreen({super.key});

  static final List<Map<String, String>> items = List.generate(
    18,
    (index) => {
      'title': 'Sản phẩm #${index + 1}',
      'code': 'SKU-${1000 + index}',
      'price': '${(index + 1) * 50}.000 VNĐ',
      'description': 'Đây là chi tiết chi tiết thông tin của mục sản phẩm thứ ${index + 1}.',
    },
  );

  void _showDetailDialog(BuildContext context, int index) {
    final item = items[index];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.cyan.shade100,
              child: Text(
                '${index + 1}',
                style: const TextStyle(color: Colors.cyan, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(item['title']!)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📌 Chỉ mục (Index): $index'),
            const SizedBox(height: 6),
            Text('🏷️ Mã SKU: ${item['code']}'),
            const SizedBox(height: 6),
            Text('💰 Giá bán: ${item['price']}'),
            const Divider(height: 20),
            Text('📝 Mô tả: ${item['description']}'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.cyan,
              foregroundColor: Colors.white,
            ),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('👆 Chạm Ô Hiển Thị AlertDialog'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 cột
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.9,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => _showDetailDialog(context, index),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.cyan.shade100,
                      child: Icon(Icons.shopping_bag, color: Colors.cyan.shade800),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['price']!,
                      style: const TextStyle(
                        color: Colors.cyan,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
