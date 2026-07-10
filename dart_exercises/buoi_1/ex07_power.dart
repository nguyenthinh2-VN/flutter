import 'dart:math';

num calculatePower(num base, num exponent) {
  return pow(base, exponent);
}

void main() {
  num base = 5;
  num exponent = 3;
  num result = calculatePower(base, exponent);
  print("$base^$exponent = $result");
}
