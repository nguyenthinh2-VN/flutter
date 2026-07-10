void main() {
  // 1. Tạo một danh sách rỗng kiểu chuỗi có tên là days
  List<String> days = [];

  // 2. Sử dụng phương thức add để thêm tên của 7 ngày
  days.add("Thứ Hai");
  days.add("Thứ Ba");
  days.add("Thứ Tư");
  days.add("Thứ Năm");
  days.add("Thứ Sáu");
  days.add("Thứ Bảy");
  days.add("Chủ Nhật");

  // 3. In tất cả các ngày
  print("Danh sách 7 ngày trong tuần:");
  for (String day in days) {
    print(day);
  }
}
