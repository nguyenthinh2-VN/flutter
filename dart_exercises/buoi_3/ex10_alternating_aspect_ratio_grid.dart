import 'package:flutter/material.dart';

void main() {
  runApp(const AlternatingGridApp());
}

class AlternatingGridApp extends StatelessWidget {
  const AlternatingGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Grid Tỷ Lệ Xen Kẽ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const AlternatingGridScreen(),
    );
  }
}

class AlternatingGridScreen extends StatelessWidget {
  const AlternatingGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📐 Grid Tỷ Lệ Khung Hình Xen Kẽ'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text('🟦 Chẵn: Tỷ lệ 1:1 (Square)', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('🟧 Lẻ: Tỷ lệ 2:1 (Wide)', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            // Sử dụng GridView với layout xen kẽ linh hoạt
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.2, // Ratio trung bình
              ),
              itemCount: 16,
              itemBuilder: (context, index) {
                // Tỷ lệ xen kẽ: 1:1 (Vuông) và 2:1 (Hình chữ nhật)
                final isSquare = index % 2 == 0;
                final aspectRatioText = isSquare ? 'Tỷ lệ 1 : 1' : 'Tỷ lệ 2 : 1';
                final color = isSquare ? Colors.pink.shade300 : Colors.purple.shade300;

                return Card(
                  elevation: 3,
                  color: color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AspectRatio(
                    aspectRatio: isSquare ? 1.0 : 2.0,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              isSquare ? Icons.crop_square : Icons.crop_landscape,
                              color: Colors.white,
                              size: 32,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Mục #${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              aspectRatioText,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
