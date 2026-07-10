void printEvenNumbers(int start, int end) {
  print("Các số chẵn nằm giữa $start và $end là:");
  int min = start < end ? start : end;
  int max = start < end ? end : start;
  List<int> evens = [];
  for (int i = min; i <= max; i++) {
    if (i % 2 == 0) {
      evens.add(i);
    }
  }
  print(evens.join(', '));
}

void main() {
  printEvenNumbers(1, 20);
}
