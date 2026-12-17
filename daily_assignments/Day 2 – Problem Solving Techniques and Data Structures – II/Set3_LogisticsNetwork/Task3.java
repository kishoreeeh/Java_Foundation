import java.util.*;

public class Task3 {

    static class LogisticsNetwork {
        private final Map<String, List<String>> adj = new LinkedHashMap<>();

        public void addHub(String hub) {
            adj.putIfAbsent(hub, new ArrayList<>());
        }

        public void addDirectRoute(String hubA, String hubB) {
            addHub(hubA);
            addHub(hubB);
            adj.get(hubA).add(hubB);
            adj.get(hubB).add(hubA);
        }

        public void printAdjacencyList() {
            System.out.println("=== 10-Hub Network Adjacency List ===");
            for (Map.Entry<String, List<String>> entry : adj.entrySet()) {
                System.out.println("  " + entry.getKey() + " -> " + entry.getValue());
            }
        }

        public List<String> fewestHopsBFS(String start, String destination) {
            if (!adj.containsKey(start) || !adj.containsKey(destination)) {
                return Collections.emptyList();
            }
            Queue<String> queue = new LinkedList<>();
            Map<String, String> parent = new HashMap<>();
            Set<String> visited = new HashSet<>();

            queue.offer(start);
            visited.add(start);
            parent.put(start, null);

            while (!queue.isEmpty()) {
                String curr = queue.poll();
                if (curr.equals(destination)) {
                    List<String> route = new ArrayList<>();
                    for (String node = destination; node != null; node = parent.get(node)) {
                        route.add(node);
                    }
                    Collections.reverse(route);
                    return route;
                }
                for (String neighbor : adj.get(curr)) {
                    if (!visited.contains(neighbor)) {
                        visited.add(neighbor);
                        parent.put(neighbor, curr);
                        queue.offer(neighbor);
                    }
                }
            }
            return Collections.emptyList();
        }

        public List<String> reachableHubsDFS(String depot) {
            List<String> reachable = new ArrayList<>();
            if (!adj.containsKey(depot)) return reachable;
            Set<String> visited = new HashSet<>();
            dfsHelper(depot, visited, reachable);
            return reachable;
        }

        private void dfsHelper(String hub, Set<String> visited, List<String> reachable) {
            visited.add(hub);
            reachable.add(hub);
            for (String neighbor : adj.get(hub)) {
                if (!visited.contains(neighbor)) {
                    dfsHelper(neighbor, visited, reachable);
                }
            }
        }
    }

    public static void main(String[] args) {
        LogisticsNetwork net = new LogisticsNetwork();

        net.addDirectRoute("DEL", "JAI");
        net.addDirectRoute("DEL", "CCU");
        net.addDirectRoute("DEL", "HYD");
        net.addDirectRoute("JAI", "AMD");
        net.addDirectRoute("AMD", "BOM");
        net.addDirectRoute("BOM", "PNQ");
        net.addDirectRoute("BOM", "HYD");
        net.addDirectRoute("PNQ", "BLR");
        net.addDirectRoute("HYD", "BLR");
        net.addDirectRoute("HYD", "MAA");
        net.addDirectRoute("HYD", "CCU");
        net.addDirectRoute("BLR", "COK");
        net.addDirectRoute("MAA", "COK");

        net.printAdjacencyList();

        List<String> route = net.fewestHopsBFS("AMD", "COK");
        System.out.println("\nFewest-hops route AMD -> COK (BFS): " + route
                + " (" + (route.size() - 1) + " hops)");

        List<String> reachable = net.reachableHubsDFS("HYD");
        System.out.println("All hubs reachable from Central Depot 'HYD' (DFS, "
                + reachable.size() + " hubs): " + reachable);
    }
}

/*
output
=== 10-Hub Network Adjacency List ===
  DEL -> [JAI, CCU, HYD]
  JAI -> [DEL, AMD]
  CCU -> [DEL, HYD]
  HYD -> [DEL, BOM, BLR, MAA, CCU]
  AMD -> [JAI, BOM]
  BOM -> [AMD, PNQ, HYD]
  PNQ -> [BOM, BLR]
  BLR -> [PNQ, HYD, COK]
  MAA -> [HYD, COK]
  COK -> [BLR, MAA]

Fewest-hops route AMD -> COK (BFS): [AMD, BOM, PNQ, BLR, COK] (4 hops)
All hubs reachable from Central Depot 'HYD' (DFS, 10 hubs): [HYD, DEL, JAI, AMD, BOM, PNQ, BLR, COK, MAA, CCU]

the 10 courier hubs and direct routes are stored in an adjacency list
i used bfs to find the route with the fewest hops between two hubs
i used dfs starting from the central hyd depot to list every reachable hub
*/
