import "dart:io";
import "dart:math";

int calc_step(int n, int seed_len) {
  int d = 1 + 8 * (n - seed_len);
  return ((-1 + sqrt(d)) / 2).ceil();
}

void main() {
  var lines = File("example.txt").readAsStringSync().split("\n").toList();

  String initial_seed = lines[0].replaceAll("Seed: ", "");
  int seedlen = initial_seed.length;
  int pwdstart = int.parse(lines[1].replaceAll("Password start: ", ""));
  int pwdlen = int.parse(lines[2].replaceAll("Password length: ", ""));

  // part 1
  int n = 1;
  String seed = "${initial_seed}";

  while (seed.length < pwdstart + pwdlen) {
    String cut = seed.substring(n - 1, n + n - 1);
    cut = cut.split("").reversed.join();
    seed = "${seed}${cut}";
    n += 1;
  }

  print(seed.substring(pwdstart - 1, pwdstart + pwdlen - 1));

  // part 2
  pwdstart += 100000000000000;
  for (int i = pwdstart; i < pwdstart + pwdlen; i += 1) {
    // for (int i = 12; i < 12 + 4; i += 1) {
    int step = calc_step(i, seedlen);
    int pos_in_step = i - seedlen - ((step * (step - 1)) ~/ 2);
    print("${step}, ${pos_in_step}");
  }
}
