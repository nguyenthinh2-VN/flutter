String reverseString(String input) {
  return input.split('').reversed.join('');
}

void main() {
  String original = "Hello World";
  String reversed = reverseString(original);
  print("Chuỗi ban đầu: $original");
  print("Chuỗi đảo ngược: $reversed");
}
