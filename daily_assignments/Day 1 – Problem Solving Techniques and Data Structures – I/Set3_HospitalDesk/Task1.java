import java.util.*;

public class Task1 {

    static int linearSearch(int[] ids, int target) {
        for (int i = 0; i < ids.length; i++) {
            if (ids[i] == target) {
                return i;
            }
        }
        return -1;
    }

    static int binarySearch(int[] ids, int target) {
        int left = 0, right = ids.length - 1;
        while (left <= right) {
            int mid = (left + right) / 2;
            if (ids[mid] == target) {
                return mid;
            } else if (ids[mid] < target) {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }
        return -1;
    }

    public static void main(String[] args) {
        int n = 20000;
        int[] patientIds = new int[n];
        for (int i = 0; i < n; i++) {
            patientIds[i] = 200001 + i;
        }

        Random r = new Random(5);
        int[] queries = new int[1000];
        for (int i = 0; i < 1000; i++) {
            queries[i] = 200001 + r.nextInt(n);
        }

        long t1 = System.currentTimeMillis();
        for (int q : queries) {
            linearSearch(patientIds, q);
        }
        long linMs = System.currentTimeMillis() - t1;

        long t2 = System.currentTimeMillis();
        for (int q : queries) {
            binarySearch(patientIds, q);
        }
        long binMs = System.currentTimeMillis() - t2;

        System.out.println("20,000 Patient Records | 1,000 Look-ups:");
        System.out.println("Linear Search Time: " + linMs + " ms");
        System.out.println("Binary Search Time: " + binMs + " ms");
    }
}


/*
output
20,000 Patient Records | 1,000 Look-ups:
Linear Search Time: 22 ms
Binary Search Time: 0 ms

we need to look up patient records fast across 20000 sorted ids
so i ran 1000 lookups using linear search and binary search to compare speed
binary search finishes almost instantly because it halves the search space each step
*/
