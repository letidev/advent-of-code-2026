import 'dart:io';

final Map<String, int> dist = const {
  "r": 1,
  "o": 2,
  "y": 3,
  "g": 4,
  "b": 5,
  "v": 6,
};

void main() {
  List<String> input = File("input.txt")
      .readAsStringSync()
      .trim()
      .split("")
      .toList();

  String curr = "r";
  int sum = 0;

  input.forEach((next) {
    if (dist[curr]! < dist[next]!) {
      sum += (dist[next]! - dist[curr]!);
    } else {
      sum += (dist[next]! - dist[curr]! + 6);
    }

    curr = next;
  });

  print(sum);
}
