import "dart:collection";
import "dart:io";

Map<String, Set<String>> adj = {};

Map<String, int> bfs(String src) {
  Map<String, int> dist = {src: 0};
  Queue<String> q = Queue();
  q.add(src);

  while (q.isNotEmpty) {
    var curr = q.removeFirst();

    for (var neighbor in adj[curr]!) {
      if (!dist.containsKey(neighbor)) {
        dist[neighbor] = dist[curr]! + 1;
        q.add(neighbor);
      }
    }
  }

  return dist;
}

void main() {
  var lines = File("input.txt").readAsStringSync().split("\n").toList();

  for (var line in lines) {
    var spl = line.split("-");
    var source = spl[0];
    var edges = spl[1].split(",");

    if (adj.containsKey(source)) {
      adj[source]!.addAll(edges);
    } else {
      adj[source] = edges.toSet();
    }

    for (var edge in edges) {
      if (adj.containsKey(edge)) {
        adj[edge]!.add(source);
      } else {
        adj[edge] = {source};
      }
    }
  }

  List<String> corners = [];

  adj.forEach((key, _) {
    if (adj[key]!.length == 2) {
      corners.add(key);
    }
  });

  for (var key in adj.keys) {
    if (adj[key]!.length == 4) {
      var dist = bfs(key);

      if (dist[corners[0]] == dist[corners[1]] &&
          dist[corners[1]] == dist[corners[2]] &&
          dist[corners[2]] == dist[corners[3]]) {
        print(key);
        break;
      }
    }
  }
}
