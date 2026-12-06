import "dart:io";

Map<String, Set<String>> adj = {};

void bfs(Map<String, int> dist, String node) {
  for (var neighbour in adj[node]!) {
    if (!dist.containsKey(neighbour) || dist[neighbour]! > dist[node]! + 1) {
      dist[neighbour] = dist[node]! + 1;
      bfs(dist, neighbour);
    }
  }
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
      Map<String, int> dist = {key: 0};
      bfs(dist, key);

      if (dist[corners[0]] == dist[corners[1]] &&
          dist[corners[1]] == dist[corners[2]] &&
          dist[corners[2]] == dist[corners[3]]) {
        print(key);
        break;
      }
    }
  }
}
