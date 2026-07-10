void main() {
  // 1. Tạo một tập hợp (Set) các loại trái cây
  Set<String> fruits = {"Táo", "Chuối", "Cam", "Xoài", "Nho"};

  // 2. In tất cả các loại trái cây bằng vòng lặp
  print("Tập hợp các loại trái cây:");
  for (String fruit in fruits) {
    print(fruit);
  }
}
