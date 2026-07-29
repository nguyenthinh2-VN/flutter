import 'package:flutter/material.dart';

void main() {
  runApp(const HybridImageGridApp());
}

class HybridImageGridApp extends StatelessWidget {
  const HybridImageGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lưới Ảnh Hỗn Hợp (Asset & Network)',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HybridImageGridScreen(),
    );
  }
}

class ImageItem {
  final String title;
  final String path;
  final bool isAsset;

  ImageItem({required this.title, required this.path, required this.isAsset});
}

class HybridImageGridScreen extends StatelessWidget {
  const HybridImageGridScreen({super.key});

  // Danh sách kết hợp cả nguồn ảnh cục bộ (Asset) và mạng (Network)
  static final List<ImageItem> imageItems = [
    ImageItem(
      title: 'Cún Asset (Cục bộ)',
      path: 'assets/images/puppy.png',
      isAsset: true,
    ),
    ImageItem(
      title: 'Phong cảnh Unsplash (Mạng)',
      path: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=400',
      isAsset: false,
    ),
    ImageItem(
      title: 'Sample Asset (Cục bộ)',
      path: 'assets/images/sample.png',
      isAsset: true,
    ),
    ImageItem(
      title: 'Mèo Chơi Nắng (Mạng)',
      path: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=400',
      isAsset: false,
    ),
    ImageItem(
      title: 'Thành phố ban đêm (Mạng)',
      path: 'https://images.unsplash.com/photo-1519501025264-65ba15a82390?w=400',
      isAsset: false,
    ),
    ImageItem(
      title: 'Biển xanh cát trắng (Mạng)',
      path: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400',
      isAsset: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🖼️ Lưới Ảnh Hỗn Hợp (Asset & Network)'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.85,
        ),
        itemCount: imageItems.length,
        itemBuilder: (context, index) {
          final item = imageItems[index];

          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                item.isAsset
                    ? Image.asset(
                        item.path,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.purple.shade100,
                          child: const Icon(Icons.image, size: 50, color: Colors.purple),
                        ),
                      )
                    : Image.network(
                        item.path,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: Colors.grey.shade100,
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.red.shade100,
                          child: const Icon(Icons.broken_image, size: 50, color: Colors.red),
                        ),
                      ),
                // Gradient mờ giúp hiển thị chữ rõ hơn
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                // Huy hiệu nguồn tài nguyên (Asset vs Network)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: item.isAsset ? Colors.orange.shade800 : Colors.blue.shade800,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      item.isAsset ? 'Cục bộ (Asset)' : 'Mạng (Network)',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Tiêu đề ảnh
                Positioned(
                  bottom: 12,
                  left: 12,
                  right: 12,
                  child: Text(
                    item.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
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
