import java.util.*;

public class Task3 {

    static class ServiceGraph {
        private final Map<String, List<String>> adj = new LinkedHashMap<>();

        public void addService(String service) {
            adj.putIfAbsent(service, new ArrayList<>());
        }

        public void addDependency(String prerequisite, String dependent) {
            addService(prerequisite);
            addService(dependent);
            adj.get(prerequisite).add(dependent);
        }

        public List<String> getDeploymentOrderBFS() {
            Map<String, Integer> inDegree = new LinkedHashMap<>();
            for (String s : adj.keySet()) {
                inDegree.put(s, 0);
            }
            for (String u : adj.keySet()) {
                for (String v : adj.get(u)) {
                    inDegree.put(v, inDegree.get(v) + 1);
                }
            }

            Queue<String> queue = new LinkedList<>();
            for (Map.Entry<String, Integer> entry : inDegree.entrySet()) {
                if (entry.getValue() == 0) {
                    queue.offer(entry.getKey());
                }
            }

            List<String> order = new ArrayList<>();
            while (!queue.isEmpty()) {
                String current = queue.poll();
                order.add(current);
                for (String next : adj.get(current)) {
                    inDegree.put(next, inDegree.get(next) - 1);
                    if (inDegree.get(next) == 0) {
                        queue.offer(next);
                    }
                }
            }

            if (order.size() != adj.size()) {
                return Collections.emptyList();
            }
            return order;
        }

        public boolean hasCircularDependencyDFS() {
            Map<String, Integer> state = new HashMap<>();
            for (String s : adj.keySet()) {
                state.put(s, 0);
            }
            for (String s : adj.keySet()) {
                if (state.get(s) == 0 && dfsCycle(s, state)) {
                    return true;
                }
            }
            return false;
        }

        private boolean dfsCycle(String node, Map<String, Integer> state) {
            state.put(node, 1);
            for (String next : adj.get(node)) {
                if (state.get(next) == 1) {
                    return true;
                }
                if (state.get(next) == 0 && dfsCycle(next, state)) {
                    return true;
                }
            }
            state.put(node, 2);
            return false;
        }
    }

    public static void main(String[] args) {
        ServiceGraph validGraph = new ServiceGraph();
        validGraph.addDependency("database", "inventory");
        validGraph.addDependency("auth", "cart");
        validGraph.addDependency("inventory", "pricing");
        validGraph.addDependency("pricing", "cart");
        validGraph.addDependency("cart", "checkout");
        validGraph.addDependency("payment", "checkout");
        validGraph.addDependency("checkout", "notification");

        System.out.println("=== Case 1: Normal Microservice Dependencies ===");
        System.out.println("Circular dependency detected (DFS)? " + validGraph.hasCircularDependencyDFS());
        System.out.println("Valid deployment order (BFS)      : " + validGraph.getDeploymentOrderBFS());

        ServiceGraph cyclicGraph = new ServiceGraph();
        cyclicGraph.addDependency("inventory", "pricing");
        cyclicGraph.addDependency("pricing", "promo");
        cyclicGraph.addDependency("promo", "cart");
        cyclicGraph.addDependency("cart", "pricing");

        System.out.println("\n=== Case 2: Broken Graph with Circular Dependency ===");
        System.out.println("Circular dependency detected (DFS)? " + cyclicGraph.hasCircularDependencyDFS());
        List<String> order = cyclicGraph.getDeploymentOrderBFS();
        System.out.println("Deployment order result (BFS)     : "
                + (order.isEmpty() ? "BLOCKED (cycle prevents valid order)" : order));
    }
}

/*
output
=== Case 1: Normal Microservice Dependencies ===
Circular dependency detected (DFS)? false
Valid deployment order (BFS)      : [database, auth, payment, inventory, pricing, cart, checkout, notification]

=== Case 2: Broken Graph with Circular Dependency ===
Circular dependency detected (DFS)? true
Deployment order result (BFS)     : BLOCKED (cycle prevents valid order)

microservices depend on each other so i modeled them as a directed graph
i used bfs topological sort to print a valid deployment order step by step
i also used dfs to detect if any circular dependency loop blocks deployment
*/
