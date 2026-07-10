import 'dart:io';

void main() {
  List<String> tasks = [];
  bool isRunning = true;

  print("=== CHƯƠNG TRÌNH QUẢN LÝ CÔNG VIỆC BẮT ĐẦU ===");

  while (isRunning) {
    print("\n=========================");
    print("   MENU QUẢN LÝ CÔNG VIỆC");
    print("=========================");
    print("1. Xem danh sách nhiệm vụ");
    print("2. Thêm nhiệm vụ mới");
    print("3. Xóa nhiệm vụ");
    print("4. Thoát");
    stdout.write("Lựa chọn của bạn (1-4): ");
    
    String? choice = stdin.readLineSync();
    if (choice == null) break;
    choice = choice.trim();

    switch (choice) {
      case '1':
        viewTasks(tasks);
        break;
      case '2':
        addTask(tasks);
        break;
      case '3':
        deleteTask(tasks);
        break;
      case '4':
        print("\nCảm ơn bạn đã sử dụng chương trình. Tạm biệt!");
        isRunning = false;
        break;
      default:
        print("\nLựa chọn không hợp lệ! Vui lòng chọn từ 1 đến 4.");
    }
  }
}

// Hàm xem danh sách nhiệm vụ
void viewTasks(List<String> tasks) {
  print("\n--- DANH SÁCH NHIỆM VỤ ---");
  if (tasks.isEmpty) {
    print("Hiện tại không có nhiệm vụ nào.");
  } else {
    for (int i = 0; i < tasks.length; i++) {
      print("${i + 1}. ${tasks[i]}");
    }
  }
}

// Hàm thêm nhiệm vụ mới
void addTask(List<String> tasks) {
  print("\n--- THÊM NHIỆM VỤ MỚI ---");
  stdout.write("Nhập tên nhiệm vụ: ");
  String? taskName = stdin.readLineSync();
  
  if (taskName != null && taskName.trim().isNotEmpty) {
    tasks.add(taskName.trim());
    print("Đã thêm nhiệm vụ thành công!");
  } else {
    print("Tên nhiệm vụ không được để trống!");
  }
}

// Hàm xóa nhiệm vụ
void deleteTask(List<String> tasks) {
  print("\n--- XÓA NHIỆM VỤ ---");
  if (tasks.isEmpty) {
    print("Không có nhiệm vụ nào để xóa.");
    return;
  }
  
  // Hiển thị danh sách nhiệm vụ hiện tại để người dùng dễ chọn
  for (int i = 0; i < tasks.length; i++) {
    print("${i + 1}. ${tasks[i]}");
  }
  
  stdout.write("Nhập số thứ tự nhiệm vụ muốn xóa (1 - ${tasks.length}): ");
  String? indexInput = stdin.readLineSync();
  
  if (indexInput != null) {
    int? index = int.tryParse(indexInput.trim());
    if (index != null && index >= 1 && index <= tasks.length) {
      String removedTask = tasks.removeAt(index - 1);
      print("Đã xóa nhiệm vụ: '$removedTask' thành công!");
    } else {
      print("Số thứ tự không hợp lệ!");
    }
  }
}
