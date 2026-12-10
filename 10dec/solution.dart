import "dart:collection";
import "dart:io";

void main() {
  var lines = File("input.txt").readAsStringSync().split("\n").toList();
  List<List<String>> regions = [[]];
  int n = 0;

  for (var line in lines) {
    if (line.trim() == "") {
      n += 1;
      regions.add([]);
    } else {
      regions[n].add(line);
    }
  }

  int mul = 1;

  for (var region in regions) {
    int sum = 0;

    final visited = List.generate(
      region.length,
      (_) => List.filled(region[0].length, false),
    );

    // robots always start on the second row
    for (int j = 1; j < region[1].length; j += 1) {
      if (region[1][j] == "@") {
        Queue<(int, int, int)> queue = Queue();
        queue.add((1, j, 0));

        while (queue.isNotEmpty) {
          var block = queue.removeFirst();

          if (visited[block.$1][block.$2]) {
            continue;
          }

          visited[block.$1][block.$2] = true;

          if (region[block.$1][block.$2] == "S") {
            sum += block.$3;
            break;
          }

          if (region[block.$1 + 1][block.$2] != "#") {
            queue.add((block.$1 + 1, block.$2, block.$3 + 1));
          }

          if (region[block.$1 - 1][block.$2] != "#") {
            queue.add((block.$1 - 1, block.$2, block.$3 + 1));
          }

          if (region[block.$1][block.$2 + 1] != "#") {
            queue.add((block.$1, block.$2 + 1, block.$3 + 1));
          }

          if (region[block.$1][block.$2 - 1] != "#") {
            queue.add((block.$1, block.$2 - 1, block.$3 + 1));
          }
        }
      }
    }

    mul *= sum;
  }

  print(mul);
}
