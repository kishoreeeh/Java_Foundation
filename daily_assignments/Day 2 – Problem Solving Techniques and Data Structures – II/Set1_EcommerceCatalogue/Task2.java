import java.util.*;

public class Task2 {

    static class Entry {
        String sku;
        String productInfo;
        Entry next;

        Entry(String sku, String productInfo) {
            this.sku = sku;
            this.productInfo = productInfo;
        }
    }

    static class ChainingHashTable {
        private final Entry[] buckets;
        private final int capacity;

        ChainingHashTable(int capacity) {
            this.capacity = capacity;
            this.buckets = new Entry[capacity];
        }

        public int bucketIndex(String key) {
            return Math.abs(key.hashCode()) % capacity;
        }

        public void put(String sku, String productInfo) {
            int idx = bucketIndex(sku);
            Entry head = buckets[idx];
            Entry curr = head;
            while (curr != null) {
                if (curr.sku.equals(sku)) {
                    curr.productInfo = productInfo;
                    return;
                }
                curr = curr.next;
            }
            Entry newEntry = new Entry(sku, productInfo);
            newEntry.next = head;
            buckets[idx] = newEntry;
        }

        public String get(String sku) {
            int idx = bucketIndex(sku);
            Entry curr = buckets[idx];
            while (curr != null) {
                if (curr.sku.equals(sku)) {
                    return curr.productInfo;
                }
                curr = curr.next;
            }
            return null;
        }

        public String describeBucket(int idx) {
            StringBuilder sb = new StringBuilder();
            Entry curr = buckets[idx];
            while (curr != null) {
                sb.append("[").append(curr.sku).append(" -> ").append(curr.productInfo).append("]");
                if (curr.next != null) sb.append(" -> ");
                curr = curr.next;
            }
            return sb.toString();
        }
    }

    public static void main(String[] args) {
        ChainingHashTable smallTable = new ChainingHashTable(8);
        String sku1 = "SKU-100";
        String sku2 = "SKU-108";
        for (int i = 101; i < 200; i++) {
            String candidate = "SKU-" + i;
            if (smallTable.bucketIndex(candidate) == smallTable.bucketIndex(sku1)) {
                sku2 = candidate;
                break;
            }
        }

        smallTable.put(sku1, "Wireless Mouse ($25)");
        smallTable.put(sku2, "USB-C Hub ($40)");
        int collisionBucket = smallTable.bucketIndex(sku1);

        System.out.println("=== Part 1: Small Hash Table Collision Demo (capacity = 8) ===");
        System.out.println(sku1 + " hashes to bucket " + smallTable.bucketIndex(sku1));
        System.out.println(sku2 + " hashes to bucket " + smallTable.bucketIndex(sku2));
        System.out.println("Collision bucket " + collisionBucket + " chain: " + smallTable.describeBucket(collisionBucket));
        System.out.println("Lookup " + sku1 + ": " + smallTable.get(sku1));
        System.out.println("Lookup " + sku2 + ": " + smallTable.get(sku2));

        int totalSkus = 100_000;
        ChainingHashTable customTable = new ChainingHashTable(131_072);
        Map<String, String> builtInMap = new HashMap<>(131_072);

        String[] keys = new String[totalSkus];
        for (int i = 0; i < totalSkus; i++) {
            keys[i] = "SKU-" + (100000 + i);
            String val = "Product #" + i;
            customTable.put(keys[i], val);
            builtInMap.put(keys[i], val);
        }

        Random rand = new Random(42);
        String[] queries = new String[totalSkus];
        for (int i = 0; i < totalSkus; i++) {
            queries[i] = keys[rand.nextInt(totalSkus)];
        }

        long t1 = System.nanoTime();
        int customHits = 0;
        for (String q : queries) {
            if (customTable.get(q) != null) customHits++;
        }
        long customNs = System.nanoTime() - t1;

        long t2 = System.nanoTime();
        int builtInHits = 0;
        for (String q : queries) {
            if (builtInMap.get(q) != null) builtInHits++;
        }
        long builtInNs = System.nanoTime() - t2;

        System.out.println("\n=== Part 2: 100,000 SKU Look-up Comparison ===");
        System.out.println("Custom Chaining HashTable (" + customHits + " hits): " + (customNs / 1_000_000.0) + " ms");
        System.out.println("Built-in Java HashMap     (" + builtInHits + " hits): " + (builtInNs / 1_000_000.0) + " ms");
    }
}

/*
output
=== Part 1: Small Hash Table Collision Demo (capacity = 8) ===
SKU-100 hashes to bucket 7
SKU-108 hashes to bucket 7
Collision bucket 7 chain: [SKU-108 -> USB-C Hub ($40)] -> [SKU-100 -> Wireless Mouse ($25)]
Lookup SKU-100: Wireless Mouse ($25)
Lookup SKU-108: USB-C Hub ($40)

=== Part 2: 100,000 SKU Look-up Comparison ===
Custom Chaining HashTable (100000 hits): 47.2758 ms
Built-in Java HashMap     (100000 hits): 35.389 ms

we need instant sku lookup so i built a small hash table using linked list chaining
when two skus land in the same bucket they chain together so no data is lost
then i tested 100000 skus and saw built in hashmap is faster than the custom table
*/
