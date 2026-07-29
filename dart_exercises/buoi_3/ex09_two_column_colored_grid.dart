import 'package:flutter/material.dart';

void main() {
  runApp(const TwoColumnGridApp());
}

class TwoColumnGridApp extends StatelessWidget {
  const TwoColumnGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GridView 2 Cột Màu Sắc',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const TwoColumnGridScreen(),
    );
  }
}

class TwoColumnGridScreen extends StatelessWidget {
  const TwoColumnGridScreen({super.key});

  // 20 màu sắc độc đáo cho 20 ô vuông
  static final List<Color> colors = [
    Colors.red.shade400,
    Colors.pink.shade400,
    Colors.purple.shade400,
    Colors.deepPurple.shade400,
    Colors.indigo.shade400,
    Colors.blue.shade400,
    Colors.lightBlue.shade400,
    Colors.cyan.shade400,
    Colors.teal.shade400,
    Colors.green.shade400,
    Colors.lightGreen.shade400,
    Colors.lime.shade400,
    Colors.yellow.shade700,
    Colors.amber.shade600,
    Colors.orange.shade500,
    Colors.deepOrange.shade400,
    Colors.brown.shade400,
    Colors.grey.shade600,
    Colors.blueGrey.shade400,
    Colors.black87,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🟩 GridView 2 Cột (20 Ô Màu)'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Bố cục 2 cột
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.0, // Ô vuông tỷ lệ 1:1
        ),
        itemCount: 20, // 20 ô vuông
        itemBuilder: (context, index) {
          final color = colors[index % colors.length];

          return Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 6,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Họa tiết trang trí góc
                Positioned(
                  right: -10,
                  bottom: -10,
                  child: Icon(
                    Icons.palette,
                    size: 80,
                    color: Colors.white.withOpacity(0.2),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Ô #${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              blurRadius: 4,
                              color: Colors.black45,
                              offset: Offset(1, 1),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'RGB: ${color.red}, ${color.green}, ${color.blue}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 12,
                        ),
                      ),
                    ],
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
