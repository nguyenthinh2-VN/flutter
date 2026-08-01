import 'dart:convert';
import 'package:flutter/material.dart';

void main() {
  runApp(const LocalJsonReaderApp());
}

class LocalJsonReaderApp extends StatelessWidget {
  const LocalJsonReaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Đọc Tệp JSON Cục Bộ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const LocalJsonReaderScreen(),
    );
  }
}

class LocalJsonReaderScreen extends StatelessWidget {
  const LocalJsonReaderScreen({super.key});

  // Hàm đọc dữ liệu tệp JSON từ thư mục assets
  Future<List<dynamic>> _loadLocalJsonData(BuildContext context) async {
    final String response =
        await DefaultAssetBundle.of(context).loadString('assets/data/users.json');
    final data = await jsonDecode(response);
    return data as List<dynamic>;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📄 Đọc JSON Cục Bộ (Assets)'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _loadLocalJsonData(context),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Đang đọc tệp assets/data/users.json...'),
                ],
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Lỗi khi đọc tệp JSON:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Tệp JSON rỗng!'));
          }

          final users = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.deepOrange.shade100,
                    child: Text(
                      '${user['id']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  title: Text(
                    user['name'] ?? 'Không tên',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.work, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(user['role'] ?? ''),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(Icons.email, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(user['email'] ?? ''),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
