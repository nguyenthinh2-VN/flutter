import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const GoogleFontsApp());
}

class GoogleFontsApp extends StatelessWidget {
  const GoogleFontsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ứng Dụng Google Fonts',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const GoogleFontsScreen(),
    );
  }
}

class GoogleFontsScreen extends StatefulWidget {
  const GoogleFontsScreen({super.key});

  @override
  State<GoogleFontsScreen> createState() => _GoogleFontsScreenState();
}

class _GoogleFontsScreenState extends State<GoogleFontsScreen> {
  int _selectedFontIndex = 0;

  final List<Map<String, dynamic>> _fonts = [
    {'name': 'Pacifico (Nghệ Thuật)', 'style': GoogleFonts.pacifico()},
    {'name': 'Roboto (Hiện Đại)', 'style': GoogleFonts.roboto()},
    {'name': 'Open Sans (Thanh Lịch)', 'style': GoogleFonts.openSans()},
    {'name': 'Dancing Script (Viết Tay)', 'style': GoogleFonts.dancingScript()},
    {'name': 'Montserrat (Mạnh Mẽ)', 'style': GoogleFonts.montserrat()},
  ];

  @override
  Widget build(BuildContext context) {
    final currentFont = _fonts[_selectedFontIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('✨ Phông Chữ Google Fonts'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Chọn phông chữ Google Fonts bên dưới:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_fonts.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(_fonts[index]['name']),
                      selected: _selectedFontIndex == index,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedFontIndex = index;
                          });
                        }
                      },
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Xin Chào Việt Nam!',
                        style: (currentFont['style'] as TextStyle).copyWith(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Đây là văn bản demo sử dụng gói thư viện Google Fonts trong Flutter. Phông chữ được tải tự động theo tên phông được chọn.',
                        style: (currentFont['style'] as TextStyle).copyWith(
                          fontSize: 18,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
