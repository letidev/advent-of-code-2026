import 'dart:io';

final String COLORS = "roygbv";
final String WEIGHT = "rvgbyo";

int getSum(List<String> input) {
  String curr = "r";
  int sum = 0;

  input.forEach((next) {
    int dc = COLORS.indexOf(curr);
    int dn = COLORS.indexOf(next);

    if (dc < dn) {
      sum += (dn - dc);
    } else {
      sum += (dn - dc + 6);
    }
    curr = next;
  });

  return sum;
}

void main() {
  List<String> input = File("input.txt")
      .readAsStringSync()
      .trim()
      .split("")
      .toList();

  // part 1
  print(getSum(input));

  // part 2
  input.sort((a, b) => WEIGHT.indexOf(a).compareTo(WEIGHT.indexOf(b)));
  print(getSum(input));
}
