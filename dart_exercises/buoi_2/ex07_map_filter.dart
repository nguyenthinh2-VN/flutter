void main() {
  // 1. Tạo một bản đồ (Map) với tên (khóa) và số điện thoại (giá trị)
  Map<String, String> contacts = {
    "An": "0901234567",
    "Khoa": "0912345678",
    "Bình": "0987654321",
    "Nam": "0977888999",
    "Vy": "0933444555",
    "Tuấn": "0944555666",
    "Linh": "0955666777"
  };

  print("Danh bạ điện thoại:");
  contacts.forEach((name, phone) => print("$name: $phone"));

  // 2. Sử dụng hàm where để tìm tất cả các khóa (tên) có độ dài bằng 4
  // Do Map.keys trả về một Iterable, chúng ta có thể gọi .where() trực tiếp trên đó
  Iterable<String> keysLength4 = contacts.keys.where((key) => key.length == 4);

  print("\nCác khóa (tên) có độ dài bằng 4:");
  for (String name in keysLength4) {
    print("- $name (Số ĐT: ${contacts[name]})");
  }
}
