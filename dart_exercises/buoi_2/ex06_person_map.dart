void main() {
  // 1. Tạo một bản đồ (Map) với các khóa là tên, địa chỉ, tuổi, quốc gia
  Map<String, dynamic> personInfo = {
    "tên": "Nguyễn Văn A",
    "địa chỉ": "123 Đường Lê Lợi, Quận 1",
    "tuổi": 25,
    "quốc gia": "Việt Nam"
  };

  print("Thông tin ban đầu:");
  personInfo.forEach((key, value) => print("$key: $value"));

  // 2. Cập nhật tên quốc gia thành quốc gia khác
  personInfo["quốc gia"] = "Nhật Bản";

  // 3. In tất cả các khóa và giá trị sau khi cập nhật
  print("\nThông tin sau khi cập nhật quốc gia:");
  for (var entry in personInfo.entries) {
    print("${entry.key}: ${entry.value}");
  }
}
