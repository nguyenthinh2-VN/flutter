void main() {
  // 1. Thêm tên 7 người bạn vào danh sách
  List<String> friends = [
    "Bình",
    "An",
    "Cường",
    "Anh",
    "Dũng",
    "Vy",
    "Ánh"
  ];

  print("Danh sách bạn bè: $friends");

  // 2. Tìm một tên bắt đầu bằng chữ cái 'a' hoặc 'A'
  // Sử dụng phương thức firstWhere
  String firstMatch = friends.firstWhere(
    (name) => name.toLowerCase().startsWith('a'),
    orElse: () => "Không tìm thấy"
  );
  print("Tên đầu tiên bắt đầu bằng chữ 'a'/'A': $firstMatch");

  // Tìm tất cả các tên bắt đầu bằng chữ 'a'/'A' bằng phương thức where
  List<String> allMatches = friends.where((name) => name.toLowerCase().startsWith('a')).toList();
  print("Tất cả các tên bắt đầu bằng chữ 'a'/'A': $allMatches");
}
