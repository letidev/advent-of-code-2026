import "dart:io";

int app(String op, int value) {
  return value * 10 + int.parse(op);
}

int mul(String op, int value) {
  return value * int.parse(op.substring(1));
}

int div(String op, int value) {
  return value ~/ int.parse(op.substring(1));
}

int replace(String op, int value) {
  var arr = op.split("->");
  return int.parse(value.toString().replaceAll(arr[0], arr[1]));
}

int oct(int value) {
  return int.parse(value.toRadixString(8));
}

int bksp(int value) {
  if (value < 10) {
    return 0;
  }
  return value ~/ 10;
}

int calc(String op, value) {
  if (op == "bksp") {
    return bksp(value);
  } else if (op == "oct") {
    return oct(value);
  } else if (op.contains("->")) {
    return replace(op, value);
  } else if (op.contains("/")) {
    return div(op, value);
  } else if (op.contains("*")) {
    return mul(op, value);
  } else {
    return app(op, value);
  }
}

Set<int> seen = {};
List<String> ops = [];

void iterate(int step, int value) {
  seen.add(value);

  if (step == 3) {
    return;
  }

  for (var op in ops) {
    iterate(step + 1, calc(op, value));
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
}
