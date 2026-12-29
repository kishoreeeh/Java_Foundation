import java.util.*;

public class Task1 {

    static class Node {
        String category;
        Node left;
        Node right;

        Node(String category) {
            this.category = category;
        }
    }

    static class CategoryBST {
        Node root;

        public void insert(String category) {
            root = insertRec(root, category);
        }

        private Node insertRec(Node current, String category) {
            if (current == null) {
                return new Node(category);
            }
            int cmp = category.compareToIgnoreCase(current.category);
            if (cmp < 0) {
                current.left = insertRec(current.left, category);
            } else if (cmp > 0) {
                current.right = insertRec(current.right, category);
            }
            return current;
        }

        public boolean search(String category) {
            Node current = root;
            while (current != null) {
                int cmp = category.compareToIgnoreCase(current.category);
                if (cmp == 0) {
                    return true;
                } else if (cmp < 0) {
                    current = current.left;
                } else {
                    current = current.right;
                }
            }
            return false;
        }

        public void inorder(Node node, List<String> result) {
            if (node == null) return;
            inorder(node.left, result);
            result.add(node.category);
            inorder(node.right, result);
        }

        public void preorder(Node node, List<String> result) {
            if (node == null) return;
            result.add(node.category);
            preorder(node.left, result);
            preorder(node.right, result);
        }

        public void postorder(Node node, List<String> result) {
            if (node == null) return;
            postorder(node.left, result);
            postorder(node.right, result);
            result.add(node.category);
        }
    }

    public static void main(String[] args) {
        String[] categories = {
            "Home", "Electronics", "Toys", "Books", "Furniture",
            "Sports", "Watches", "Apparel", "Cameras", "Garden",
            "Kitchen", "Beauty", "Footwear", "Gaming", "Grocery"
        };

        CategoryBST bst = new CategoryBST();
        for (String cat : categories) {
            bst.insert(cat);
        }

        System.out.println("Inserted " + categories.length + " categories into BST.");
        System.out.println("Search 'Cameras' : " + (bst.search("Cameras") ? "Found" : "Not Found"));
        System.out.println("Search 'Jewelry' : " + (bst.search("Jewelry") ? "Found" : "Not Found"));

        List<String> inorderList = new ArrayList<>();
        List<String> preorderList = new ArrayList<>();
        List<String> postorderList = new ArrayList<>();

        bst.inorder(bst.root, inorderList);
        bst.preorder(bst.root, preorderList);
        bst.postorder(bst.root, postorderList);

        System.out.println("\nInorder   (A-Z sorted): " + inorderList);
        System.out.println("Preorder  (Root first): " + preorderList);
        System.out.println("Postorder (Root last) : " + postorderList);
    }
}

/*
output
Inserted 15 categories into BST.
Search 'Cameras' : Found
Search 'Jewelry' : Not Found

Inorder   (A-Z sorted): [Apparel, Beauty, Books, Cameras, Electronics, Footwear, Furniture, Gaming, Garden, Grocery, Home, Kitchen, Sports, Toys, Watches]
Preorder  (Root first): [Home, Electronics, Books, Apparel, Beauty, Cameras, Furniture, Footwear, Garden, Gaming, Grocery, Toys, Sports, Kitchen, Watches]
Postorder (Root last) : [Beauty, Apparel, Cameras, Books, Footwear, Gaming, Grocery, Garden, Furniture, Electronics, Kitchen, Sports, Watches, Toys, Home]

we need fast category search and alphabetical listing so i used a binary search tree
the insert method places smaller names on the left and larger names on the right
then i ran inorder preorder and postorder traversals to print all 15 categories
*/
