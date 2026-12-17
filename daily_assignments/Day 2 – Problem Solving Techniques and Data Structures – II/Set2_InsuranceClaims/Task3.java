import java.util.*;

public class Task3 {

    static class WorkflowGraph {
        private final Map<String, List<String>> adj = new LinkedHashMap<>();

        public void addStage(String stage) {
            adj.putIfAbsent(stage, new ArrayList<>());
        }

        public void addTransition(String from, String to) {
            addStage(from);
            addStage(to);
            adj.get(from).add(to);
        }

        public List<String> shortestPathBFS(String start, String target) {
            if (!adj.containsKey(start) || !adj.containsKey(target)) {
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
                if (curr.equals(target)) {
                    List<String> path = new ArrayList<>();
                    for (String node = target; node != null; node = parent.get(node)) {
                        path.add(node);
                    }
                    Collections.reverse(path);
                    return path;
                }
                for (String next : adj.get(curr)) {
                    if (!visited.contains(next)) {
                        visited.add(next);
                        parent.put(next, curr);
                        queue.offer(next);
                    }
                }
            }
            return Collections.emptyList();
        }

        public boolean hasLoopDFS() {
            Map<String, Integer> state = new HashMap<>();
            for (String s : adj.keySet()) state.put(s, 0);

            for (String s : adj.keySet()) {
                if (state.get(s) == 0 && dfs(s, state)) {
                    return true;
                }
            }
            return false;
        }

        private boolean dfs(String curr, Map<String, Integer> state) {
            state.put(curr, 1);
            for (String next : adj.get(curr)) {
                if (state.get(next) == 1) return true;
                if (state.get(next) == 0 && dfs(next, state)) return true;
            }
            state.put(curr, 2);
            return false;
        }
    }

    public static void main(String[] args) {
        WorkflowGraph emptyGraph = new WorkflowGraph();
        System.out.println("Test 1 (Empty graph) -> path: " + emptyGraph.shortestPathBFS("Registration", "Settlement")
                + ", hasLoop: " + emptyGraph.hasLoopDFS());

        WorkflowGraph normalFlow = new WorkflowGraph();
        normalFlow.addTransition("Registration", "Assessment");
        normalFlow.addTransition("Registration", "FastTrackApproval");
        normalFlow.addTransition("FastTrackApproval", "Settlement");
        normalFlow.addTransition("Assessment", "Surveyor");
        normalFlow.addTransition("Surveyor", "Settlement");

        System.out.println("\nTest 2 (Normal Workflow):");
        System.out.println("  Shortest path Registration -> Settlement (BFS): "
                + normalFlow.shortestPathBFS("Registration", "Settlement"));
        System.out.println("  Unreachable Settlement -> Registration (BFS)  : "
                + normalFlow.shortestPathBFS("Settlement", "Registration"));
        System.out.println("  Loop detected (DFS)? " + normalFlow.hasLoopDFS());

        WorkflowGraph cyclicFlow = new WorkflowGraph();
        cyclicFlow.addTransition("Registration", "Assessment");
        cyclicFlow.addTransition("Assessment", "Surveyor");
        cyclicFlow.addTransition("Surveyor", "Assessment");
        cyclicFlow.addTransition("Surveyor", "Settlement");

        System.out.println("\nTest 3 (Workflow with Loop):");
        System.out.println("  Loop detected (DFS)? " + cyclicFlow.hasLoopDFS());
    }
}

/*
output
Test 1 (Empty graph) -> path: [], hasLoop: false

Test 2 (Normal Workflow):
  Shortest path Registration -> Settlement (BFS): [Registration, FastTrackApproval, Settlement]
  Unreachable Settlement -> Registration (BFS)  : []
  Loop detected (DFS)? false

Test 3 (Workflow with Loop):
  Loop detected (DFS)? true

claim approval stages move from one step to another so i used a directed graph
bfs finds the shortest path with the fewest stages from registration to settlement
dfs checks if any stage points back to an earlier stage and creates a loop
*/
