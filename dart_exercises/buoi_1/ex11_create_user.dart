void createUser({required String name, required int age, bool isActive = true}) {
  print("User Created - Tên: $name, Tuổi: $age, Trạng thái hoạt động: $isActive");
}

void main() {
  // Gọi hàm sử dụng giá trị mặc định cho isActive (true)
  createUser(name: "Nguyen Van A", age: 25);
  
  // Gọi hàm và thay đổi giá trị mặc định
  createUser(name: "Tran Thi B", age: 30, isActive: false);
}
