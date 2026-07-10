import 'dart:math';

String generateRandomPassword(int length) {
  const String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#\$%^&*()_+';
  Random rand = Random();
  StringBuffer sb = StringBuffer();
  for (int i = 0; i < length; i++) {
    sb.write(chars[rand.nextInt(chars.length)]);
  }
  return sb.toString();
}

void main() {
  int passwordLength = 12;
  String password = generateRandomPassword(passwordLength);
  print("Mật khẩu ngẫu nhiên độ dài $passwordLength ký tự: $password");
}
