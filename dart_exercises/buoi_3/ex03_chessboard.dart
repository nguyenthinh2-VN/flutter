import 'package:flutter/material.dart';

void main() {
  runApp(const ChessboardApp());
}

class ChessboardApp extends StatelessWidget {
  const ChessboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bàn Cờ Vua',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const ChessboardScreen(),
    );
  }
}

class ChessboardScreen extends StatelessWidget {
  const ChessboardScreen({super.key});

  // Ký tự các quân cờ Vua (Đen và Trắng)
  static final List<String?> initialBoard = [
    // Hàng 8 (Đen)
    '♜', '♞', '♝', '♛', '♚', '♝', '♞', '♜',
    // Hàng 7 (Tốt đen)
    '♟', '♟', '♟', '♟', '♟', '♟', '♟', '♟',
    // Hàng 6-3 (Trống)
    null, null, null, null, null, null, null, null,
    null, null, null, null, null, null, null, null,
    null, null, null, null, null, null, null, null,
    null, null, null, null, null, null, null, null,
    // Hàng 2 (Tốt trắng)
    '♙', '♙', '♙', '♙', '♙', '♙', '♙', '♙',
    // Hàng 1 (Trắng)
    '♖', '♘', '♗', '♕', '♔', '♗', '♘', '♖',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('♟️ Bàn Cờ Vua (GridView)'),
        centerTitle: true,
        backgroundColor: Colors.brown.shade700,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: AspectRatio(
          aspectRatio: 1.0, // Đảm bảo bàn cờ luôn là hình vuông
          child: Container(
            margin: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.brown.shade900, width: 4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
              ),
              itemCount: 64,
              itemBuilder: (context, index) {
                final row = index ~/ 8;
                final col = index % 8;
                // Ô màu trắng hoặc nâu xen kẽ
                final isLightSquare = (row + col) % 2 == 0;
                final piece = initialBoard[index];

                return Container(
                  color: isLightSquare
                      ? const Color(0xFFEEEED2)
                      : const Color(0xFF769656),
                  child: Center(
                    child: piece != null
                        ? Text(
                            piece,
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: (row < 2) ? Colors.black : Colors.white,
                              shadows: const [
                                Shadow(
                                  blurRadius: 2,
                                  color: Colors.black26,
                                  offset: Offset(1, 1),
                                )
                              ],
                            ),
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
