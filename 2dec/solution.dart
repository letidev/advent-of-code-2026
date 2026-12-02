import 'dart:io';

final Map<String, int> dist = const {
  "r": 1,
  "o": 2,
  "y": 3,
  "g": 4,
  "b": 5,
  "v": 6,
};

final Map<int, String> rdist = const {
  1: "r",
  2: "o",
  3: "y",
  4: "g",
  5: "b",
  6: "v",
};

int getDist(String curr, String next) {
  if (dist[curr]! < dist[next]!) {
    return (dist[next]! - dist[curr]!);
  } else {
    return (dist[next]! - dist[curr]! + 6);
  }
}

void main() {
  List<String> input = File("input.txt")
      .readAsStringSync()
      .trim()
      .split("")
      .toList();

  String curr = "r";
  int sum = 0;

  Map<String, int> instr = {"r": 0, "o": 0, "y": 0, "g": 0, "b": 0, "v": 0};

  input.forEach((next) {
    sum += getDist(curr, next);
    instr[next] = instr[next]! + 1; // for part 2
    curr = next;
  });

  // part 1
  print(sum);

  // part 2
  sum = 0;
  curr = "r";
  while (instr.isNotEmpty) {
    if (instr.containsKey(curr)) {
      sum += instr[curr]! * 6;
      instr.remove(curr);
    } else {
      // find next furthest waypoint
      String? next;
      for (int i = 1; i < 6; i += 1) {
        var potential = dist[curr]! - i;
        if (potential < 1) {
          potential += 6;
        }

        if (instr[rdist[potential]] != null) {
          next = rdist[potential];
          break;
        }
      }

      if (next != null && instr[next]! > 0) {
        // get 1 time from current to next and (n-1) times from next to itself
        sum += getDist(curr, next);

        if (instr[next]! - 1 > 0) {
          sum += (instr[next]! - 1) * 6;
        }

        curr = next;
        instr.remove(curr);
      } else {
        instr.remove(next);
      }
    }
  }

  print(sum);
}
