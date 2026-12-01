import 'dart:io';

void main() {
  List<int> input = File("input.txt")
      .readAsStringSync()
      .trim()
      .split("\n")
      .map((e) => int.parse(e))
      .toList();

  var map = Map<int, int>();

  for (int value in input) {
    map[value] = (map[value] ?? 0) + 1;
  }

  var sorted = map.keys.toList()..sort((a, b) => map[b]!.compareTo(map[a]!));
  var len = sorted.length;
  print(sorted[0] * sorted[1] * sorted[2]);
  print(sorted[len - 1] * sorted[len - 2] * sorted[len - 3]);
}
