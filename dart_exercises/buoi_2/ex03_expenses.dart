import 'dart:io';

void main() {
  List<double> expenses = [];
  print("--- Chương trình tính tổng chi tiêu ---");
  print("Nhập số tiền chi tiêu của bạn. Nhập 'q' hoặc để trống để dừng nhập.");

  while (true) {
    stdout.write("Nhập số tiền: ");
    String? input = stdin.readLineSync();
    
    if (input == null) break;
    input = input.trim().toLowerCase();
    
    if (input == 'q' || input.isEmpty) {
      break;
    }

    double? expense = double.tryParse(input);
    if (expense != null) {
      if (expense < 0) {
        print("Số tiền chi tiêu không thể âm. Vui lòng nhập lại.");
      } else {
        expenses.add(expense);
      }
    } else {
      print("Giá trị nhập không hợp lệ. Vui lòng nhập một con số.");
    }
  }

  print("\n--- Kết quả chi tiêu ---");
  if (expenses.isEmpty) {
    print("Bạn chưa nhập khoản chi tiêu nào.");
  } else {
    print("Danh sách các khoản chi tiêu: $expenses");
    double total = expenses.reduce((value, element) => value + element);
    print("Tổng số tiền đã chi tiêu: ${total.toStringAsFixed(2)}");
  }
}
