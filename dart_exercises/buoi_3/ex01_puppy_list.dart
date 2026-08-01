import 'package:flutter/material.dart';

void main() {
  runApp(const PuppyListApp());
}

class PuppyListApp extends StatelessWidget {
  const PuppyListApp({super.key});

  @override
  Widget build(BuildContext meContext) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Danh Sách Chú Cún',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      home: const PuppyListScreen(),
    );
  }
}

class PuppyListScreen extends StatelessWidget {
  const PuppyListScreen({super.key});

  // Danh sách 10 chú cún với ảnh demo từ Unsplash / Picsum
  static final List<Map<String, String>> puppies = List.generate(
    10,
    (index) => {
      'name': 'Chú Cún #${index + 1}',
      'breed': [
        'Poodle Xù',
        'Golden Retriever',
        'Corgi Chân Ngắn',
        'Shiba Inu',
        'Husky Ngáo',
        'Pug Mặt Nệ',
        'Phốc Hươu',
        'Chihuahua',
        'Samoyed',
        'Beagle'
      ][index % 10],
      'imageUrl': 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=400&auto=format&fit=crop&q=80&sig=$index',
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🐶 Danh Sách 10 Chú Cún'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: puppies.length,
        itemBuilder: (context, index) {
          final puppy = puppies[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12.0),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                  child: Image.network(
                    puppy['imageUrl']!,
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 110,
                      height: 110,
                      color: Colors.amber.shade100,
                      child: const Icon(Icons.pets, size: 50, color: Colors.amber),
                    ),
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return SizedBox(
                        width: 110,
                        height: 110,
                        child: Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          puppy['name']!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Giống: ${puppy['breed']}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.star, size: 18, color: Colors.orange.shade400),
                            const SizedBox(width: 4),
                            const Text('4.9 (Đáng yêu)'),
                          ],
                        ),
                      ],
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
