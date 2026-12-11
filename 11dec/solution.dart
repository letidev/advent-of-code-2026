import 'dart:io';

void main() {
  int acc = 2026;

  var lines = File("input.txt").readAsLinesSync();
  RegExp add = RegExp(r'^acc = acc \+ (-?\d+)$');
  RegExp sub = RegExp(r'^acc = (-?\d+) - acc$');
  RegExp addIfLess = RegExp(r'^acc = acc \+ (-?\d+) if acc < (-?\d+)$');
  RegExp addIfMore = RegExp(r'^acc = acc \+ (-?\d+) if acc > (-?\d+)$');
  RegExp subIfLess = RegExp(r'^acc = (-?\d+) - acc if acc < (-?\d+)$');
  RegExp subIfMore = RegExp(r'^acc = (-?\d+) - acc if acc > (-?\d+)$');

  for (var line in lines) {
    if (add.hasMatch(line)) {
      final match = add.firstMatch(line);
      final [a] = match!.groups([1]).map((s) => int.parse(s!)).toList();
      acc += a;
    } else if (sub.hasMatch(line)) {
      final match = sub.firstMatch(line);
      final [a] = match!.groups([1]).map((s) => int.parse(s!)).toList();
      acc = a - acc;
    } else if (addIfMore.hasMatch(line)) {
      final match = addIfMore.firstMatch(line);
      final [a, b] = match!.groups([1, 2]).map((s) => int.parse(s!)).toList();

      if (acc > b) {
        acc += a;
      }
    } else if (addIfLess.hasMatch(line)) {
      final match = addIfLess.firstMatch(line);
      final [a, b] = match!.groups([1, 2]).map((s) => int.parse(s!)).toList();

      if (acc < b) {
        acc += a;
      }
    } else if (subIfMore.hasMatch(line)) {
      final match = subIfMore.firstMatch(line);
      final [a, b] = match!.groups([1, 2]).map((s) => int.parse(s!)).toList();

      if (acc > b) {
        acc = a - acc;
      }
    } else if (subIfLess.hasMatch(line)) {
      final match = subIfLess.firstMatch(line);
      final [a, b] = match!.groups([1, 2]).map((s) => int.parse(s!)).toList();

      if (acc < b) {
        acc = a - acc;
      }
    }
  }

  print(acc);
}
