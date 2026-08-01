import 'package:flutter/material.dart';

void main() {
  runApp(const NetworkImageApp());
}

class NetworkImageApp extends StatelessWidget {
  const NetworkImageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tải Ảnh Mạng & Xử Lý Lỗi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const NetworkImageScreen(),
    );
  }
}

class NetworkImageScreen extends StatefulWidget {
  const NetworkImageScreen({super.key});

  @override
  State<NetworkImageScreen> createState() => _NetworkImageScreenState();
}

class _NetworkImageScreenState extends State<NetworkImageScreen> {
  // Link ảnh hợp lệ và link ảnh hỏng để thử nghiệm xử lý lỗi
  String _currentUrl = 'https://images.unsplash.com/photo-1517849845537-4d257902454a?w=600';
  bool _isBrokenUrl = false;

  void _toggleUrl() {
    setState(() {
      _isBrokenUrl = !_isBrokenUrl;
      if (_isBrokenUrl) {
        _currentUrl = 'https://invalid-domain-name-xyz123.com/broken-image.jpg';
      } else {
        _currentUrl = 'https://images.unsplash.com/photo-1517849845537-4d257902454a?w=600';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌐 Tải Ảnh URL & Xử Lý Lỗi'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: _toggleUrl,
              icon: Icon(_isBrokenUrl ? Icons.check_circle : Icons.error),
              label: Text(_isBrokenUrl ? 'Chuyển Sang URL Đúng' : 'Thử Thử Nghiệm URL Lỗi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _isBrokenUrl ? Colors.green : Colors.redAccent,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Đang tải từ URL:\n$_currentUrl',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.network(
                  _currentUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // Trạng thái đang tải (Loading Builder)
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                          const SizedBox(height: 12),
                          const Text('Đang tải hình ảnh từ mạng...'),
                        ],
                      ),
                    );
                  },
                  // Trạng thái xử lý khi gặp lỗi (Error Builder)
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.red.shade50,
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.broken_image,
                            size: 80,
                            color: Colors.redAccent,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Không Thể Tải Hình Ảnh!',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Đã xảy ra lỗi mạng hoặc địa chỉ URL không tồn tại.\nChi tiết: $error',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 13, color: Colors.black54),
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton.icon(
                            onPressed: () => setState(() {}),
                            icon: const Icon(Icons.refresh),
                            label: const Text('Thử tải lại'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
