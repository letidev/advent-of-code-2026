import "dart:io";

void main() {
  List<String> input = File("input.txt")
      .readAsStringSync()
      .split("\n")
      .toList();

  int n = input.length;
  // part 1
  int sum = 0;
  for (int i = 0; i < n - 1; i += 1) {
    for (int j = 0; j < n - 1; j += 1) {
      for (int k = 1; i + k < n && j + k < n; k += 1) {
        if (input[i][j] == "#" &&
            input[i + k][j + k] == "#" &&
            input[i + k][j] == "#" &&
            input[i][j + k] == "#") {
          sum += 1;
        }
      }
    }
  }

  print(sum);
}

/*
.#...
....#
.....
#....
...#.

0,1  1,4
3,0  4,3
*/
