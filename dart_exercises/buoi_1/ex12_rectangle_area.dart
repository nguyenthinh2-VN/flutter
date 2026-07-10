double calculateArea([double length = 1.0, double width = 1.0]) {
  return length * width;
}

void main() {
  // Gọi không truyền đối số (sử dụng mặc định 1 * 1)
  print("Diện tích mặc định (length = 1.0, width = 1.0): ${calculateArea()}");
  
  // Gọi truyền 1 đối số (length = 5.0, width = 1.0)
  print("Diện tích với length = 5.0, width = 1.0: ${calculateArea(5.0)}");
  
  // Gọi truyền cả 2 đối số (length = 5.0, width = 3.0)
  print("Diện tích với length = 5.0, width = 3.0: ${calculateArea(5.0, 3.0)}");
}
