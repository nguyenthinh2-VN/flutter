import 'package:flutter/material.dart';

void main() {
  runApp(const OrientationGridApp());
}

class OrientationGridApp extends StatelessWidget {
  const OrientationGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Grid Đáp Ứng Theo Hướng Màn Hình',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const OrientationGridScreen(),
    );
  }
}

class OrientationGridScreen extends StatelessWidget {
  const OrientationGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📱 Grid Đáp Ứng Theo Hướng'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          final isPortrait = orientation == Orientation.portrait;
          // Màn hình dọc (Portrait) = 2 cột, Màn hình ngang (Landscape) = 4 cột
          final crossAxisCount = isPortrait ? 2 : 4;

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                color: isPortrait ? Colors.blue.shade100 : Colors.green.shade100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isPortrait ? Icons.stay_current_portrait : Icons.stay_current_landscape,
                      color: isPortrait ? Colors.blue.shade900 : Colors.green.shade900,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isPortrait
                          ? 'Màn hình Dọc (Portrait): 2 cột'
                          : 'Màn hình Ngang (Landscape): 4 cột',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isPortrait ? Colors.blue.shade900 : Colors.green.shade900,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount, // Thay đổi số cột linh hoạt
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.1,
                  ),
                  itemCount: 24,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      color: isPortrait ? Colors.blue.shade50 : Colors.green.shade50,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () {},
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                backgroundColor: isPortrait ? Colors.blue : Colors.green,
                                foregroundColor: Colors.white,
                                child: Text('${index + 1}'),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Mục #${index + 1}',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
