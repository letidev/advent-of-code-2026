import 'dart:io';

int getSum(List<String> input) => input
    .map((curr) => "roygbv".indexOf(curr))
    .fold(0, (sum, idx) => sum + 6 - (sum - idx) % 6);

void main() {
  List<String> input = File("input.txt").readAsStringSync().split("").toList();
  print("part 1: ${getSum(input)}");
  print(
    "part 2: ${getSum(input..sort((a, b) => "rvgbyo".indexOf(a).compareTo("rvgbyo".indexOf(b))))}",
  );
}
