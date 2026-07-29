import 'package:flutter/material.dart';

void main() {
  runApp(const InfiniteScrollApp());
}

class InfiniteScrollApp extends StatelessWidget {
  const InfiniteScrollApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ListView Cuộn Vô Hạn',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const InfiniteScrollScreen(),
    );
  }
}

class InfiniteScrollScreen extends StatefulWidget {
  const InfiniteScrollScreen({super.key});

  @override
  State<InfiniteScrollScreen> createState() => _InfiniteScrollScreenState();
}

class _InfiniteScrollScreenState extends State<InfiniteScrollScreen> {
  final List<String> _items = List.generate(20, (index) => 'Mục dữ liệu #${index + 1}');
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    // Lắng nghe sự kiện cuộn màn hình
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !_isLoadingMore) {
        _loadMoreItems();
      }
    });
  }

  // Giả lập tải thêm 10 mục dữ liệu mới từ API
  Future<void> _loadMoreItems() async {
    setState(() {
      _isLoadingMore = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    final currentLength = _items.length;
    final newItems = List.generate(
      10,
      (index) => 'Mục dữ liệu #${currentLength + index + 1} (Mới tải)',
    );

    if (mounted) {
      setState(() {
        _items.addAll(newItems);
        _isLoadingMore = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('♾️ ListView Cuộn Vô Hạn'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _items.clear();
            _items.addAll(List.generate(20, (index) => 'Mục dữ liệu #${index + 1}'));
          });
        },
        child: ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.all(12),
          itemCount: _items.length + 1, // Thêm 1 mục hiển thị phím/spinner loading ở cuối
          itemBuilder: (context, index) {
            if (index == _items.length) {
              // Hiển thị vòng xoay loading ở cuối danh sách
              return _isLoadingMore
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: Column(
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 8),
                            Text('Đang tải thêm dữ liệu...'),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox.shrink();
            }

            return Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurple.shade100,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  _items[index],
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Tự động tải thêm khi cuộn đến cuối'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            );
          },
        ),
      ),
    );
  }
}
