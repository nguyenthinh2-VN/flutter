import 'package:flutter/material.dart';

void main() {
  runApp(const AssetImageResponsiveApp());
}

class AssetImageResponsiveApp extends StatelessWidget {
  const AssetImageResponsiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tải Ảnh Từ Assets Đáp Ứng',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
        useMaterial3: true,
      ),
      home: const AssetImageResponsiveScreen(),
    );
  }
}

class AssetImageResponsiveScreen extends StatelessWidget {
  const AssetImageResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🖼️ Tải Ảnh Từ Asset Cục Bộ'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          final isPortrait = orientation == Orientation.portrait;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Flex(
              direction: isPortrait ? Axis.vertical : Axis.horizontal,
              children: [
                Expanded(
                  flex: 1,
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/puppy.png',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: Colors.lightGreen.shade100,
                            child: const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.image, size: 60, color: Colors.green),
                                  SizedBox(height: 8),
                                  Text('Ảnh Asset: assets/images/puppy.png'),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Chip(
                            avatar: Icon(
                              isPortrait ? Icons.crop_portrait : Icons.crop_landscape,
                            ),
                            label: Text(isPortrait ? 'Chế độ Dọc' : 'Chế độ Ngang'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: isPortrait ? 0 : 16,
                  height: isPortrait ? 16 : 0,
                ),
                Expanded(
                  flex: 1,
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Thông tin ảnh Asset:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Divider(),
                          const Text('• Thư mục: assets/images/'),
                          const Text('• Tệp: puppy.png & sample.png'),
                          const SizedBox(height: 10),
                          Text(
                            isPortrait
                                ? 'Màn hình đang ở chế độ Dọc (Portrait). Ảnh được hiển thị căn chỉnh chuẩn chiều ngang.'
                                : 'Màn hình đang ở chế độ Ngang (Landscape). Bố cục tự động chuyển sang dạng Row hai bên.',
                            style: TextStyle(color: Colors.grey.shade700),
                          ),
                        ],
                      ),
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
