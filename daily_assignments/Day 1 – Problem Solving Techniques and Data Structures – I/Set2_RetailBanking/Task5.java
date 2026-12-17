import java.util.*;

public class Task5 {

    static int dcComparisons = 0;

    static double[] findMinMaxDC(double[] a, int low, int high) {
        if (low == high) {
            return new double[]{a[low], a[low]};
        }
        if (high == low + 1) {
            dcComparisons++;
            if (a[low] < a[high]) {
                return new double[]{a[low], a[high]};
            }
            return new double[]{a[high], a[low]};
        }
        int mid = (low + high) / 2;
        double[] left = findMinMaxDC(a, low, mid);
        double[] right = findMinMaxDC(a, mid + 1, high);
        dcComparisons += 2;
        return new double[]{Math.min(left[0], right[0]), Math.max(left[1], right[1])};
    }

    public static void main(String[] args) {
        int n = 100000;
        double[] amounts = new double[n];
        Random r = new Random(2);
        for (int i = 0; i < n; i++) {
            amounts[i] = 10 + r.nextInt(50000);
        }

        int bfComparisons = 0;
        double min = amounts[0], max = amounts[0];
        for (int i = 1; i < n; i++) {
            bfComparisons++;
            if (amounts[i] < min) min = amounts[i];
            bfComparisons++;
            if (amounts[i] > max) max = amounts[i];
        }

        double[] dc = findMinMaxDC(amounts, 0, n - 1);

        System.out.println("Brute-Force        -> Min: " + min + ", Max: " + max + ", Comparisons: " + bfComparisons);
        System.out.println("Divide & Conquer   -> Min: " + dc[0] + ", Max: " + dc[1] + ", Comparisons: " + dcComparisons);
    }
}


/*
output
Brute-Force        -> Min: 10.0, Max: 50009.0, Comparisons: 199998
Divide & Conquer   -> Min: 10.0, Max: 50009.0, Comparisons: 165534

we want to find both the minimum and maximum transaction amount with fewer comparisons
brute force compares every element twice against min and max taking almost 2n comparisons
divide and conquer splits the array into pairs and merges results using fewer comparisons
*/
