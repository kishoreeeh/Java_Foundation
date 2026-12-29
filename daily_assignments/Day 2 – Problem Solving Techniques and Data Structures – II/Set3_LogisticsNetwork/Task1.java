import java.util.*;

public class Task1 {

    static class Node {
        String hubCode;
        Node left, right;

        Node(String hubCode) {
            this.hubCode = hubCode;
        }
    }

    static class HubBST {
        Node root;

        public void insert(String hubCode) {
            root = insertRec(root, hubCode);
        }

        private Node insertRec(Node node, String hubCode) {
            if (node == null) return new Node(hubCode);
            int cmp = hubCode.compareToIgnoreCase(node.hubCode);
            if (cmp < 0) node.left = insertRec(node.left, hubCode);
            else if (cmp > 0) node.right = insertRec(node.right, hubCode);
            return node;
        }

        public boolean search(String hubCode) {
            Node curr = root;
            while (curr != null) {
                int cmp = hubCode.compareToIgnoreCase(curr.hubCode);
                if (cmp == 0) return true;
                curr = (cmp < 0) ? curr.left : curr.right;
            }
            return false;
        }

        public int height(Node node) {
            if (node == null) return -1;
            return 1 + Math.max(height(node.left), height(node.right));
        }

        public void inorder(Node node, List<String> out) {
            if (node == null) return;
            inorder(node.left, out);
            out.add(node.hubCode);
            inorder(node.right, out);
        }
    }

    public static void main(String[] args) {
        String[] balancedOrder = {"HYD", "BOM", "MAA", "AMD", "DEL", "JAI", "PNQ"};
        String[] sortedOrder   = {"AMD", "BOM", "DEL", "HYD", "JAI", "MAA", "PNQ"};

        HubBST balancedTree = new HubBST();
        for (String h : balancedOrder) balancedTree.insert(h);

        HubBST skewedTree = new HubBST();
        for (String h : sortedOrder) skewedTree.insert(h);

        List<String> sortedHubs = new ArrayList<>();
        balancedTree.inorder(balancedTree.root, sortedHubs);

        System.out.println("Balanced insertion order : " + Arrays.toString(balancedOrder));
        System.out.println("Balanced BST height      : " + balancedTree.height(balancedTree.root) + " edges");
        System.out.println("Search 'DEL'             : " + (balancedTree.search("DEL") ? "Found" : "Not Found"));
        System.out.println("Search 'GOI'             : " + (balancedTree.search("GOI") ? "Found" : "Not Found"));
        System.out.println("Inorder traversal        : " + sortedHubs);

        System.out.println("\nSorted insertion order   : " + Arrays.toString(sortedOrder));
        System.out.println("Skewed BST height        : " + skewedTree.height(skewedTree.root) + " edges (worst case = N - 1)");
        System.out.println("Effect of sorted input   : Every new hub is larger than the previous one and goes");
        System.out.println("only to the right child, turning the BST into a single chain (O(n) search instead of O(log n)).");
    }
}

/*
output
Balanced insertion order : [HYD, BOM, MAA, AMD, DEL, JAI, PNQ]
Balanced BST height      : 2 edges
Search 'DEL'             : Found
Search 'GOI'             : Not Found
Inorder traversal        : [AMD, BOM, DEL, HYD, JAI, MAA, PNQ]

Sorted insertion order   : [AMD, BOM, DEL, HYD, JAI, MAA, PNQ]
Skewed BST height        : 6 edges (worst case = N - 1)
Effect of sorted input   : Every new hub is larger than the previous one and goes
only to the right child, turning the BST into a single chain (O(n) search instead of O(log n)).

we need to store courier hub codes and measure how balanced the tree stays
so i built a binary search tree with insert search and height calculation
sorted input pushes every hub to the right child and turns the tree into a straight chain
*/
