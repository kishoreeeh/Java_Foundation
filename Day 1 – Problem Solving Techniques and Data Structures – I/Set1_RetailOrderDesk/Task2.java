import java.util.*;

public class Task2 {

    static void selectionSortDesc(double[] a, boolean showPasses) {
        for (int i = 0; i < a.length - 1; i++) {
            int maxIdx = i;
            for (int j = i + 1; j < a.length; j++) {
                if (a[j] > a[maxIdx]) {
                    maxIdx = j;
                }
            }
            double temp = a[i];
            a[i] = a[maxIdx];
            a[maxIdx] = temp;

            if (showPasses && i < 3) {
                System.out.println("Pass " + (i + 1) + ": " + Arrays.toString(a));
            }
        }
    }

    static void mergeSortDesc(double[] a, int left, int right) {
        if (left >= right) {
            return;
        }
        int mid = (left + right) / 2;
        mergeSortDesc(a, left, mid);
        mergeSortDesc(a, mid + 1, right);
        merge(a, left, mid, right);
    }

    static void merge(double[] a, int left, int mid, int right) {
        double[] temp = new double[right - left + 1];
        int i = left, j = mid + 1, k = 0;

        while (i <= mid && j <= right) {
            if (a[i] >= a[j]) {
                temp[k++] = a[i++];
            } else {
                temp[k++] = a[j++];
            }
        }
        while (i <= mid) {
            temp[k++] = a[i++];
        }
        while (j <= right) {
            temp[k++] = a[j++];
        }
        for (int x = 0; x < temp.length; x++) {
            a[left + x] = temp[x];
        }
    }

    public static void main(String[] args) {
        double[] sample = {450, 120, 980, 310, 760, 200};
        System.out.println("Initial: " + Arrays.toString(sample));
        selectionSortDesc(sample, true);

        int n = 10000;
        double[] base = new double[n];
        Random r = new Random(5);
        for (int i = 0; i < n; i++) {
            base[i] = 10 + r.nextInt(5000);
        }

        double[] a1 = Arrays.copyOf(base, n);
        double[] a2 = Arrays.copyOf(base, n);
        double[] a3 = Arrays.copyOf(base, n);

        long t1 = System.currentTimeMillis();
        selectionSortDesc(a1, false);
        long selTime = System.currentTimeMillis() - t1;

        long t2 = System.currentTimeMillis();
        mergeSortDesc(a2, 0, a2.length - 1);
        long mrgTime = System.currentTimeMillis() - t2;

        long t3 = System.currentTimeMillis();
        Arrays.sort(a3);
        for (int i = 0; i < n / 2; i++) {
            double tmp = a3[i];
            a3[i] = a3[n - 1 - i];
            a3[n - 1 - i] = tmp;
        }
        long builtInTime = System.currentTimeMillis() - t3;

        System.out.println("\n10,000 Records Benchmark (Descending):");
        System.out.println("Selection Sort O(n^2)   : " + selTime + " ms");
        System.out.println("Merge Sort O(n log n)   : " + mrgTime + " ms");
        System.out.println("Built-in Arrays.sort    : " + builtInTime + " ms");
    }
}


/*
output
Initial: [450.0, 120.0, 980.0, 310.0, 760.0, 200.0]
Pass 1: [980.0, 120.0, 450.0, 310.0, 760.0, 200.0]
Pass 2: [980.0, 760.0, 450.0, 310.0, 120.0, 200.0]
Pass 3: [980.0, 760.0, 450.0, 310.0, 120.0, 200.0]

10,000 Records Benchmark (Descending):
Selection Sort O(n^2)   : 120 ms
Merge Sort O(n log n)   : 5 ms
Built-in Arrays.sort    : 21 ms

we need to sort order amounts from highest to lowest and compare sorting speeds
so i implemented selection sort and merge sort and ran both on 10000 records
selection sort takes quadratic time while merge sort runs much faster in n log n time
*/
