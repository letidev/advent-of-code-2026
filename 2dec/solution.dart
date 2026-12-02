import 'dart:io';

final String COLORS = "roygbv";
final String WEIGHT = "rvgbyo";

int getSum(List<String> input) => input
    .map((curr) => COLORS.indexOf(curr))
    .fold(0, (sum, idx) => sum + 6 - (sum - idx) % 6);

void main() {
  List<String> input = File("input.txt")
      .readAsStringSync()
      .trim()
      .split("")
      .toList();

  // part 1
  print(getSum(input));

  // part 2
  print(
    getSum(
      input..sort((a, b) => WEIGHT.indexOf(a).compareTo(WEIGHT.indexOf(b))),
    ),
  );
}
