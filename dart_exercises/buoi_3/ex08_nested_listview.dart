import 'package:flutter/material.dart';

void main() {
  runApp(const NestedListViewApp());
}

class NestedListViewApp extends StatelessWidget {
  const NestedListViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ListView Lồng Nhau',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const NestedListViewScreen(),
    );
  }
}

class NestedListViewScreen extends StatelessWidget {
  const NestedListViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📑 ListView Lồng ListView'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 3, // ListView bên ngoài có 3 mục
        itemBuilder: (context, outerIndex) {
          final outerTitle = 'Nhóm danh mục ${outerIndex + 1}';

          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.deepOrange.shade100,
                        child: Text(
                          '${outerIndex + 1}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        outerTitle,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  // ListView bên trong chứa 5 mục văn bản
                  ListView.builder(
                    shrinkWrap: true, // Cho phép ListView bên trong thu gọn theo nội dung
                    physics: const NeverScrollableScrollPhysics(), // Tắt cuộn của ListView bên trong
                    itemCount: 5, // Mỗi mục chứa 5 mục văn bản
                    itemBuilder: (context, innerIndex) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.deepOrange.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.article,
                              size: 20,
                              color: Colors.deepOrange,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Mục văn bản ${innerIndex + 1} (Thuộc $outerTitle)',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
