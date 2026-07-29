import 'package:flutter/material.dart';

void main() {
  runApp(const QuotesManagerApp());
}

class Quote {
  final String id;
  final String text;
  final String author;

  Quote({required this.id, required this.text, required this.author});
}

class QuotesManagerApp extends StatelessWidget {
  const QuotesManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quản Lý Câu Trích Dẫn',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      home: const QuotesManagerScreen(),
    );
  }
}

class QuotesManagerScreen extends StatefulWidget {
  const QuotesManagerScreen({super.key});

  @override
  State<QuotesManagerScreen> createState() => _QuotesManagerScreenState();
}

class _QuotesManagerScreenState extends State<QuotesManagerScreen> {
  // Danh sách các câu trích dẫn được lưu trữ cục bộ
  final List<Quote> _quotes = [
    Quote(
      id: '1',
      text: 'Cuộc sống là 10% những gì xảy ra với bạn và 90% cách bạn phản ứng với nó.',
      author: 'Charles R. Swindoll',
    ),
    Quote(
      id: '2',
      text: 'Hành trình ngàn dặm bắt đầu bằng một bước chân.',
      author: 'Lão Tử',
    ),
    Quote(
      id: '3',
      text: 'Cách duy nhất để làm nên sự nghiệp vĩ đại là yêu những gì bạn làm.',
      author: 'Steve Jobs',
    ),
  ];

  final TextEditingController _quoteController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();

  void _addQuote() {
    final text = _quoteController.text.trim();
    final author = _authorController.text.trim();

    if (text.isNotEmpty) {
      setState(() {
        _quotes.add(
          Quote(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            text: text,
            author: author.isEmpty ? 'Vô danh' : author,
          ),
        );
      });
      _quoteController.clear();
      _authorController.clear();
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã thêm câu trích dẫn mới!')),
      );
    }
  }

  void _deleteQuote(int index) {
    final deletedQuote = _quotes[index];
    setState(() {
      _quotes.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã xóa: "${deletedQuote.text}"'),
        action: SnackBarAction(
          label: 'Hoàn tác',
          onPressed: () {
            setState(() {
              _quotes.insert(index, deletedQuote);
            });
          },
        ),
      ),
    );
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('💬 Thêm Trích Dẫn Mới'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _quoteController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Nội dung trích dẫn',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _authorController,
              decoration: const InputDecoration(
                labelText: 'Tác giả',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: _addQuote,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber.shade700,
              foregroundColor: Colors.white,
            ),
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  void _showDetailDialog(Quote quote) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('✍️ ${quote.author}'),
        content: Text(
          '"${quote.text}"',
          style: const TextStyle(
            fontSize: 18,
            fontStyle: FontStyle.italic,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📜 Quản Lý Câu Trích Dẫn'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _quotes.isEmpty
          ? const Center(
              child: Text(
                'Chưa có trích dẫn nào.\nBấm + để thêm câu trích dẫn đầu tiên!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _quotes.length,
              itemBuilder: (context, index) {
                final quote = _quotes[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    onTap: () => _showDetailDialog(quote),
                    leading: CircleAvatar(
                      backgroundColor: Colors.amber.shade100,
                      child: const Icon(Icons.format_quote, color: Colors.amber),
                    ),
                    title: Text(
                      '"${quote.text}"',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        '— ${quote.author}',
                        style: TextStyle(
                          color: Colors.amber.shade900,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () => _deleteQuote(index),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        icon: const Icon(Icons.add_comment),
        label: const Text('Thêm trích dẫn'),
        backgroundColor: Colors.amber.shade700,
        foregroundColor: Colors.white,
      ),
    );
  }
}
