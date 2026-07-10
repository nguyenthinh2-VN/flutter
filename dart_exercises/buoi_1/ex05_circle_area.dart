import 'dart:math';

double calculateCircleArea(double radius) {
  return pi * radius * radius;
}

void main() {
  double r = 5.0;
  double area = calculateCircleArea(r);
  print("Diện tích hình tròn có bán kính $r là: $area");
}
