import "dart:collection";
import "dart:io";

void main() {
  var lines = File("input.txt").readAsStringSync().split("\n").toList();

  Map<String, (int, int)> coords = {};
  var exact = RegExp(r'[A-Z]+ is at \d+,\d+');
  var relative = RegExp(r'[A-Z]+ is [+-]\d+,[+-]\d+ from [A-Z]+');

  Queue<(String, String, String, String)> toParse = Queue();

  for (var line in lines) {
    var spl = line.split(" ");
    if (exact.hasMatch(line)) {
      var xy = spl[3].split(",").map((e) => int.parse(e)).toList();
      coords[spl[0]] = (xy[0], xy[1]);
    } else if (relative.hasMatch(line)) {
      toParse.add(("relative", spl[0], spl[2], spl[4]));
    } else {
      toParse.add(("between", spl[0], spl[3], spl[5]));
    }
  }

  while (toParse.isNotEmpty) {
    var rec = toParse.removeFirst();

    if (rec.$1 == "relative") {
      if (coords.containsKey(rec.$4)) {
        var offset_coords = rec.$3.split(",").map((e) => int.parse(e)).toList();
        coords[rec.$2] = (
          coords[rec.$4]!.$1 + offset_coords[0],
          coords[rec.$4]!.$2 + offset_coords[1],
        );
      } else {
        toParse.add(rec);
      }
    } else if (rec.$1 == "between") {
      if (coords.containsKey(rec.$3) && coords.containsKey(rec.$4)) {
        var p1 = coords[rec.$3]!;
        var p2 = coords[rec.$4]!;
        coords[rec.$2] = ((p1.$1 + p2.$1) ~/ 2, (p1.$2 + p2.$2) ~/ 2);
      } else {
        toParse.add(rec);
      }
    }

    if (coords.containsKey("SHOVEL")) {
      break;
    }
  }

  print(coords["SHOVEL"]);
}
