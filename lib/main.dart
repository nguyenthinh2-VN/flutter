import 'package:flutter/material.dart';

void main() {
  runApp(const RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant UI',
      debugShowCheckedModeBanner: false, // Tắt chữ debug góc phải
      // Cấu hình Theme: Nền đen, Material 3, màu nhấn là Cam (rất hợp với đồ ăn)
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
          surface: const Color(0xFF121212), // Nền đen sâu (Dark mode chuẩn)
          primary: Colors.orangeAccent, // Màu chủ đạo cho nút bấm/icon đang chọn
        ),
      ),
      home: const RestaurantHome(),
    );
  }
}

class RestaurantHome extends StatefulWidget {
  const RestaurantHome({super.key});

  @override
  State<RestaurantHome> createState() => _RestaurantHomeState();
}

class _RestaurantHomeState extends State<RestaurantHome> {
  int _selectedIndex = 0; // Trạng thái của Bottom Navigation Bar

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(), // Hiệu ứng cuộn mượt mà kiểu iOS
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                _buildSearchBar(),
                const SizedBox(height: 30),
                _buildSectionTitle('Danh mục'),
                const SizedBox(height: 16),
                _buildCategories(),
                const SizedBox(height: 30),
                _buildSectionTitle('Món Phổ Biến'),
                const SizedBox(height: 16),
                _buildPopularDishes(),
              ],
            ),
          ),
        ),
      ),
      // Component thanh điều hướng dưới cùng cực hiện đại của Material 3
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.transparent,
        indicatorColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Colors.orangeAccent),
            label: 'Trang chủ',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite, color: Colors.orangeAccent),
            label: 'Yêu thích',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart, color: Colors.orangeAccent),
            label: 'Giỏ hàng',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: Colors.orangeAccent),
            label: 'Hồ sơ',
          ),
        ],
      ),
    );
  }

  // 1. Phần Header: Xin chào + Avatar
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Chào buổi tối,',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Hôm nay bạn muốn ăn gì?',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        // Avatar giả lập
        const CircleAvatar(
          radius: 26,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
        ),
      ],
    );
  }

  // 2. Thanh tìm kiếm hiện đại
  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Tìm món ăn, đồ uống...',
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        suffixIcon: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.tune, color: Colors.black),
        ),
        filled: true,
        fillColor: const Color(0xFF1E1E1E), // Nền xám đen cho ô search
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none, // Bỏ viền
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }

  // Tiêu đề của các mục (Danh mục, Món phổ biến...)
  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          'Xem tất cả',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // 3. Danh sách các Category cuộn ngang
  Widget _buildCategories() {
    final categories = [
      {'icon': Icons.local_pizza, 'name': 'Pizza'},
      {'icon': Icons.lunch_dining, 'name': 'Burger'},
      {'icon': Icons.ramen_dining, 'name': 'Mì & Phở'},
      {'icon': Icons.local_cafe, 'name': 'Đồ uống'},
      {'icon': Icons.icecream, 'name': 'Tráng miệng'},
    ];

    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 20),
        itemBuilder: (context, index) {
          final isSelected = index == 0; // Giả lập chọn mục đầu tiên
          return Column(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.orangeAccent.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ]
                      : [],
                ),
                child: Icon(
                  categories[index]['icon'] as IconData,
                  color: isSelected ? Colors.black : Colors.white70,
                  size: 32,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                categories[index]['name'] as String,
                style: TextStyle(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // 4. Danh sách các món ăn phổ biến dạng Card
  Widget _buildPopularDishes() {
    // Dữ liệu giả lập hình ảnh từ Unsplash (ảnh món ăn thật)
    final items = [
      {
        'name': 'Hamburger Bò Phô Mai',
        'desc': 'Bò nướng than hoa mềm mọng, phô mai cheddar.',
        'price': '85.000đ',
        'rating': '4.8',
        'image':
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&q=80&w=400',
      },
      {
        'name': 'Pizza Pepperoni',
        'desc': 'Vỏ bánh nướng lò củi, sốt cà chua và phô mai Ý.',
        'price': '155.000đ',
        'rating': '4.9',
        'image':
            'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?auto=format&fit=crop&q=80&w=400',
      },
      {
        'name': 'Mì Ramen Cay Cấp 7',
        'desc': 'Sợi mì tươi, nước dùng hầm xương 24h siêu cay.',
        'price': '120.000đ',
        'rating': '4.5',
        'image':
            'https://images.unsplash.com/photo-1585032226651-759b368d7246?auto=format&fit=crop&q=80&w=400',
      },
    ];

    return ListView.separated(
      shrinkWrap: true, // Quan trọng: Cho phép ListView nằm trong SingleChildScrollView
      physics: const NeverScrollableScrollPhysics(), // Tắt cuộn của ListView con
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 20),
      itemBuilder: (context, index) {
        final item = items[index];

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E), // Nền xám đen cho thẻ món ăn
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              // Ảnh món ăn bên trái, bo tròn
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                ),
                child: Image.network(
                  item['image']!,
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              // Thông tin món ăn bên phải
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['name']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis, // Cắt chữ dài thành ...
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['desc']!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item['price']!,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary, // Chữ giá tiền màu Cam
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.orangeAccent, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                item['rating']!,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
