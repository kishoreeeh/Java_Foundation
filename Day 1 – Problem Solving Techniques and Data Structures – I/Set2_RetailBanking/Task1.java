import java.util.*;

public class Task1 {

    static int comparisons;

    static int linearSearch(int[] arr, int target) {
        comparisons = 0;
        for (int i = 0; i < arr.length; i++) {
            comparisons++;
            if (arr[i] == target) {
                return i;
            }
        }
        return -1;
    }

    static int binarySearch(int[] arr, int target) {
        comparisons = 0;
        int left = 0, right = arr.length - 1;
        while (left <= right) {
            int mid = (left + right) / 2;
            comparisons++;
            if (arr[mid] == target) {
                return mid;
            } else if (arr[mid] < target) {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }
        return -1;
    }

    public static void main(String[] args) {
        int n = 100000;
        int[] ids = new int[n];
        for (int i = 0; i < n; i++) {
            ids[i] = 100001 + i;
        }

        linearSearch(ids, ids[0]);
        int linBest = comparisons;
        binarySearch(ids, ids[(n - 1) / 2]);
        int binBest = comparisons;

        Random r = new Random(1);
        long linSum = 0, binSum = 0;
        for (int i = 0; i < 1000; i++) {
            int target = ids[r.nextInt(n)];
            linearSearch(ids, target);
            linSum += comparisons;
            binarySearch(ids, target);
            binSum += comparisons;
        }

        linearSearch(ids, -1);
        int linWorst = comparisons;
        binarySearch(ids, -1);
        int binWorst = comparisons;

        System.out.println("100,000 Sorted Transaction IDs:");
        System.out.println("Best Case    -> Linear: " + linBest + " cmps | Binary: " + binBest + " cmps");
        System.out.println("Average Case -> Linear: " + (linSum / 1000) + " cmps | Binary: " + (binSum / 1000) + " cmps");
        System.out.println("Worst Case   -> Linear: " + linWorst + " cmps | Binary: " + binWorst + " cmps");
    }
}


/*
output
100,000 Sorted Transaction IDs:
Best Case    -> Linear: 1 cmps | Binary: 1 cmps
Average Case -> Linear: 49799 cmps | Binary: 15 cmps
Worst Case   -> Linear: 100000 cmps | Binary: 16 cmps

we want to measure how many comparisons linear search and binary search take on 100000 ids
linear search checks one by one up to 100000 times in the worst case
binary search jumps to the middle each time and finishes in at most 16 comparisons
*/
