import 'package:flutter/material.dart';

void main() {
  runApp(const NumberListApp());
}

class NumberListApp extends StatelessWidget {
  const NumberListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Danh Sách Số 1 Đến 50',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const NumberListScreen(),
    );
  }
}

class NumberListScreen extends StatelessWidget {
  const NumberListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🔢 Danh Sách Số (1 -> 50)'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 50,
        itemBuilder: (context, index) {
          final number = index + 1;
          final isEven = number % 2 == 0;

          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 4),
            color: isEven ? Colors.indigo.shade50 : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isEven ? Colors.indigo : Colors.indigo.shade300,
                foregroundColor: Colors.white,
                child: Text('$number'),
              ),
              title: Text(
                'Mục số $number',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                isEven ? 'Số chẵn (Even number)' : 'Số lẻ (Odd number)',
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.indigo),
            ),
          );
        },
      ),
    );
  }
}
