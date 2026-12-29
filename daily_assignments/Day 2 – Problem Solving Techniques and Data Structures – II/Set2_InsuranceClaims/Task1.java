import java.util.*;

public class Task1 {

    static class Node {
        int claimId;
        Node left, right;

        Node(int claimId) {
            this.claimId = claimId;
        }
    }

    static class ClaimBST {
        Node root;

        public boolean insert(int claimId) {
            int before = size(root);
            root = insertRec(root, claimId);
            return size(root) > before;
        }

        private Node insertRec(Node node, int claimId) {
            if (node == null) return new Node(claimId);
            if (claimId < node.claimId) {
                node.left = insertRec(node.left, claimId);
            } else if (claimId > node.claimId) {
                node.right = insertRec(node.right, claimId);
            }
            return node;
        }

        public boolean search(int claimId) {
            Node curr = root;
            while (curr != null) {
                if (claimId == curr.claimId) return true;
                curr = (claimId < curr.claimId) ? curr.left : curr.right;
            }
            return false;
        }

        public int size(Node node) {
            if (node == null) return 0;
            return 1 + size(node.left) + size(node.right);
        }

        public void inorder(Node node, List<Integer> out) {
            if (node == null) return;
            inorder(node.left, out);
            out.add(node.claimId);
            inorder(node.right, out);
        }

        public void preorder(Node node, List<Integer> out) {
            if (node == null) return;
            out.add(node.claimId);
            preorder(node.left, out);
            preorder(node.right, out);
        }

        public void postorder(Node node, List<Integer> out) {
            if (node == null) return;
            postorder(node.left, out);
            postorder(node.right, out);
            out.add(node.claimId);
        }
    }

    public static void main(String[] args) {
        ClaimBST emptyTree = new ClaimBST();
        List<Integer> emptyInorder = new ArrayList<>();
        emptyTree.inorder(emptyTree.root, emptyInorder);
        System.out.println("Test Empty Tree -> search(1001): " + emptyTree.search(1001)
                + ", inorder: " + emptyInorder);

        ClaimBST bst = new ClaimBST();
        int[] claimIds = {1050, 1020, 1080, 1010, 1035, 1065, 1095, 1035};
        for (int id : claimIds) {
            boolean inserted = bst.insert(id);
            if (!inserted) {
                System.out.println("Duplicate skipped during insert: " + id);
            }
        }

        List<Integer> preorder = new ArrayList<>();
        List<Integer> inorder = new ArrayList<>();
        List<Integer> postorder = new ArrayList<>();
        bst.preorder(bst.root, preorder);
        bst.inorder(bst.root, inorder);
        bst.postorder(bst.root, postorder);

        System.out.println("\nSearch 1065: " + (bst.search(1065) ? "Found" : "Not Found"));
        System.out.println("Search 9999: " + (bst.search(9999) ? "Found" : "Not Found"));
        System.out.println("Preorder  (Root, Left, Right): " + preorder);
        System.out.println("Inorder   (Left, Root, Right): " + inorder);
        System.out.println("Postorder (Left, Right, Root): " + postorder);
        System.out.println("\nSorted Order Explanation: Inorder traversal visits Left (smaller) -> Root -> Right (larger),");
        System.out.println("so it always returns Claim IDs in ascending sorted order.");
    }
}

/*
output
Test Empty Tree -> search(1001): false, inorder: []
Duplicate skipped during insert: 1035

Search 1065: Found
Search 9999: Not Found
Preorder  (Root, Left, Right): [1050, 1020, 1010, 1035, 1080, 1065, 1095]
Inorder   (Left, Root, Right): [1010, 1020, 1035, 1050, 1065, 1080, 1095]
Postorder (Left, Right, Root): [1010, 1035, 1020, 1065, 1095, 1080, 1050]

Sorted Order Explanation: Inorder traversal visits Left (smaller) -> Root -> Right (larger),
so it always returns Claim IDs in ascending sorted order.

we need to store search and sort insurance claim ids efficiently
so i built a binary search tree that skips duplicates and searches fast
inorder traversal visits left then root then right which gives claim ids in sorted order
*/
