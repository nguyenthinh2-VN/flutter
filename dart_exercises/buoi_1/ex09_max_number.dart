double maxNumber(double a, double b, double c) {
  double max = a;
  if (b > max) {
    max = b;
  }
  if (c > max) {
    max = c;
  }
  return max;
}

void main() {
  double num1 = 15.5;
  double num2 = 42.0;
  double num3 = 23.8;
  double max = maxNumber(num1, num2, num3);
  print("Số lớn nhất trong ba số $num1, $num2, $num3 là: $max");
}
