import 'package:flutter/material.dart';

void main() {
  runApp(const ResourceSetToggleApp());
}

class ResourceSetToggleApp extends StatelessWidget {
  const ResourceSetToggleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chuyển Đổi Bộ Tài Nguyên',
      home: ResourceSetToggleScreen(),
    );
  }
}

class ResourceSetToggleScreen extends StatefulWidget {
  const ResourceSetToggleScreen({super.key});

  @override
  State<ResourceSetToggleScreen> createState() => _ResourceSetToggleScreenState();
}

class _ResourceSetToggleScreenState extends State<ResourceSetToggleScreen> {
  // Trạng thái chuyển đổi bộ tài nguyên (False = Bộ tài nguyên Thiên nhiên, True = Bộ tài nguyên Đô thị)
  bool _isUrbanSet = false;

  // Định nghĩa Bộ tài nguyên 1: Thiên Nhiên (Nature Set)
  static final Map<String, dynamic> _natureSet = {
    'name': 'Bộ Tài Nguyên Thiên Nhiên 🌿',
    'primaryColor': Colors.green,
    'backgroundColor': Colors.green.shade50,
    'cardColor': Colors.green.shade100,
    'fontFamily': 'Roboto',
    'imageUrl': 'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=500',
    'title': 'Rừng Xanh & Núi Non',
    'description': 'Tận hưởng cảm giác bình yên và thư thái cùng không gian xanh mát.',
  };

  // Định nghĩa Bộ tài nguyên 2: Đô Thị Modern (Urban Set)
  static final Map<String, dynamic> _urbanSet = {
    'name': 'Bộ Tài Nguyên Đô Thị 🏙️',
    'primaryColor': Colors.blueGrey,
    'backgroundColor': Colors.grey.shade200,
    'cardColor': Colors.blueGrey.shade100,
    'fontFamily': 'Montserrat',
    'imageUrl': 'https://images.unsplash.com/photo-1477959858617-67f30ac4ce78?w=500',
    'title': 'Thành Phố Hiện Đại',
    'description': 'Nhịp sống sôi động, hiện đại của các tòa nhà cao tầng rực rỡ.',
  };

  @override
  Widget build(BuildContext context) {
    final activeSet = _isUrbanSet ? _urbanSet : _natureSet;

    return Theme(
      data: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: activeSet['primaryColor']),
        useMaterial3: true,
      ),
      child: Scaffold(
        backgroundColor: activeSet['backgroundColor'],
        appBar: AppBar(
          title: Text(activeSet['name']),
          centerTitle: true,
          backgroundColor: activeSet['cardColor'],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SwitchListTile(
                  title: const Text(
                    'Chuyển đổi bộ tài nguyên (Resource Set):',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    _isUrbanSet
                        ? 'Đang dùng: Bộ Đô Thị (Urban)'
                        : 'Đang dùng: Bộ Thiên Nhiên (Nature)',
                  ),
                  value: _isUrbanSet,
                  onChanged: (bool value) {
                    setState(() {
                      _isUrbanSet = value;
                    });
                  },
                  secondary: Icon(
                    _isUrbanSet ? Icons.location_city : Icons.nature_people,
                    color: activeSet['primaryColor'],
                    size: 32,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          activeSet['imageUrl'],
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              activeSet['title'],
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: activeSet['primaryColor'],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              activeSet['description'],
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
