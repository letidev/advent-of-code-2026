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

  List<int> maxes = [];

  for (int i = 0; i < 3; i += 1) {
    int maxcount = 0;
    int maxnum = 0;

    map.forEach((num, count) {
      if (count > maxcount) {
        maxcount = count;
        maxnum = num;
      }
    });

    maxes.add(maxnum);
    map.remove(maxnum);
  }

  print(maxes.reduce((value, element) => value * element));
}
