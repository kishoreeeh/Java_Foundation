import java.util.*;

public class Task5 {

    static int[] mergeSortedClaims(int[] officeA, int[] officeB) {
        int n = (officeA == null) ? 0 : officeA.length;
        int m = (officeB == null) ? 0 : officeB.length;
        int[] merged = new int[n + m];

        int i = 0, j = 0, k = 0;
        while (i < n && j < m) {
            if (officeA[i] <= officeB[j]) {
                merged[k++] = officeA[i++];
            } else {
                merged[k++] = officeB[j++];
            }
        }
        while (i < n) {
            merged[k++] = officeA[i++];
        }
        while (j < m) {
            merged[k++] = officeB[j++];
        }
        return merged;
    }

    public static void main(String[] args) {
        System.out.println("Test 1 (Both empty)      : "
                + Arrays.toString(mergeSortedClaims(new int[]{}, new int[]{})));

        System.out.println("Test 2 (One empty)       : "
                + Arrays.toString(mergeSortedClaims(new int[]{}, new int[]{201, 205, 210})));

        int[] officeA = {101, 105, 110, 120, 135};
        int[] officeB = {102, 105, 115, 120, 140};
        System.out.println("Test 3 (With duplicates) : "
                + Arrays.toString(mergeSortedClaims(officeA, officeB)));
    }
}

/*
output
Test 1 (Both empty)      : []
Test 2 (One empty)       : [201, 205, 210]
Test 3 (With duplicates) : [101, 102, 105, 105, 110, 115, 120, 120, 135, 140]

both regional office claim lists are already sorted in ascending order
so i used two pointers to compare one element from each list at a time
the smaller id gets copied first which merges both lists without sorting again
*/
