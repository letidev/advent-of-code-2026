import "dart:io";

void main() {
  var lines = File("input.txt").readAsStringSync().split("\n").toList();

  String seed = lines[0].replaceAll("Seed: ", "");
  int start = int.parse(lines[1].replaceAll("Password start: ", ""));
  int length = int.parse(lines[2].replaceAll("Password length: ", ""));

  int n = 1;

  while (seed.length < start + length) {
    String cut = seed.substring(n - 1, n + n - 1);
    cut = cut.split("").reversed.join();
    seed = "${seed}${cut}";
    n += 1;
  }

  print(seed.substring(start - 1, start + length - 1));
}
