import "dart:io";

int calc(String op, value) {
  if (op == "bksp") {
    return value ~/ 10;
  } else if (op == "oct") {
    return int.parse(value.toRadixString(8));
  } else if (op.contains("->")) {
    var arr = op.split("->");
    return int.parse(value.toString().replaceAll(arr[0], arr[1]));
  } else if (op.contains("/")) {
    return value ~/ int.parse(op.substring(1));
  } else if (op.contains("*")) {
    return value * int.parse(op.substring(1));
  } else {
    return value * 10 + int.parse(op);
  }
}

Set<int> seen = {};
List<String> ops = [];

// part 1
void iterate(int step, int value) {
  seen.add(value);

  if (step == 3) {
    return;
  }

  for (var op in ops) {
    iterate(step + 1, calc(op, value));
  }
}

// part 2
void iterate2(int value) {
  if (seen.contains(value)) {
    return;
  }

  seen.add(value);

  for (var op in ops) {
    int newvalue = calc(op, value);
    iterate2(newvalue > 9999 ? value : newvalue);
  }
}

void main() {
  ops = File("input.txt")
      .readAsStringSync()
      .split(" ")
      .map((operation) => operation.substring(1, operation.length - 1))
      .toList();

  iterate(0, 0);
  print(seen.fold<int>(0, (sum, value) => sum + value));

  seen.clear();
  iterate2(0);
  print(seen.fold<int>(0, (sum, value) => sum + value));
}
