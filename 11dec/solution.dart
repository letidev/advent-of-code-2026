import 'dart:collection';
import 'dart:io';

final RegExp add = RegExp(r'^acc = acc \+ (-?\d+)$');
final RegExp sub = RegExp(r'^acc = (-?\d+) - acc$');
final RegExp addIfLess = RegExp(r'^acc = acc \+ (-?\d+) if acc < (-?\d+)$');
final RegExp addIfMore = RegExp(r'^acc = acc \+ (-?\d+) if acc > (-?\d+)$');
final RegExp subIfLess = RegExp(r'^acc = (-?\d+) - acc if acc < (-?\d+)$');
final RegExp subIfMore = RegExp(r'^acc = (-?\d+) - acc if acc > (-?\d+)$');

void part1(List<String> lines) {
  int acc = 2026;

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

void part2(List<String> lines) {
  Queue<int> nums = Queue.from([2026]);
  int idx = 0;

  for (var line in lines.reversed) {
    Queue<int> newnums = Queue();

    while (nums.isNotEmpty) {
      int num = nums.removeFirst();

      if (add.hasMatch(line)) {
        final match = add.firstMatch(line);
        final [a] = match!.groups([1]).map((s) => int.parse(s!)).toList();
        newnums.add(num - a);
      } else if (sub.hasMatch(line)) {
        final match = sub.firstMatch(line);
        final [a] = match!.groups([1]).map((s) => int.parse(s!)).toList();
        newnums.add(a - num);
      } else if (addIfLess.hasMatch(line)) {
        final match = addIfLess.firstMatch(line);
        final [a, b] = match!.groups([1, 2]).map((s) => int.parse(s!)).toList();

        if (num - a < b) {
          newnums.add(num - a);
        }

        if (num >= b) {
          newnums.add(num);
        }
      } else if (addIfMore.hasMatch(line)) {
        final match = addIfMore.firstMatch(line);
        final [a, b] = match!.groups([1, 2]).map((s) => int.parse(s!)).toList();

        if (num - a > b) {
          newnums.add(num - a);
        }

        if (num <= b) {
          newnums.add(num);
        }
      } else if (subIfLess.hasMatch(line)) {
        final match = subIfLess.firstMatch(line);
        final [a, b] = match!.groups([1, 2]).map((s) => int.parse(s!)).toList();

        if (a - num < b) {
          newnums.add(a - num);
        }

        if (num >= b) {
          newnums.add(num);
        }
      } else if (subIfMore.hasMatch(line)) {
        final match = subIfMore.firstMatch(line);
        final [a, b] = match!.groups([1, 2]).map((s) => int.parse(s!)).toList();

        if (a - num > b) {
          newnums.add(a - num);
        }

        if (num <= b) {
          newnums.add(num);
        }
      }
    }

    nums = newnums;
    print("${idx}, ${nums.length}");
    idx += 1;
  }

  print(nums.length);
}

void main() {
  var lines = File("input.txt").readAsLinesSync();
  part1(lines);
  part2(lines);
}
