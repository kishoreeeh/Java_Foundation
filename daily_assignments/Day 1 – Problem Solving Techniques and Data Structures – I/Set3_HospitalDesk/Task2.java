import java.util.*;

class Appt {
    int urgency;
    int arrivalTime;

    Appt(int urgency, int arrivalTime) {
        this.urgency = urgency;
        this.arrivalTime = arrivalTime;
    }

    int compare(Appt other) {
        if (this.urgency != other.urgency) {
            return this.urgency - other.urgency;
        }
        return this.arrivalTime - other.arrivalTime;
    }

    public String toString() {
        return "(U" + urgency + ", T" + arrivalTime + ")";
    }
}

public class Task2 {

    static int swaps = 0;

    static void selectionSort(Appt[] a, boolean showTrace) {
        swaps = 0;
        for (int i = 0; i < a.length - 1; i++) {
            int minIdx = i;
            for (int j = i + 1; j < a.length; j++) {
                if (a[j].compare(a[minIdx]) < 0) {
                    minIdx = j;
                }
            }
            if (minIdx != i) {
                Appt tmp = a[i];
                a[i] = a[minIdx];
                a[minIdx] = tmp;
                swaps++;
            }
            if (showTrace && i < 3) {
                System.out.println("Pass " + (i + 1) + ": " + Arrays.toString(a));
            }
        }
    }

    static void quickSort(Appt[] a, int low, int high) {
        if (low >= high) {
            return;
        }
        int p = partition(a, low, high);
        quickSort(a, low, p - 1);
        quickSort(a, p + 1, high);
    }

    static int partition(Appt[] a, int low, int high) {
        int mid = (low + high) / 2;
        Appt tmpMid = a[mid];
        a[mid] = a[high];
        a[high] = tmpMid;
        swaps++;

        Appt pivot = a[high];
        int i = low - 1;
        for (int j = low; j < high; j++) {
            if (a[j].compare(pivot) <= 0) {
                i++;
                if (i != j) {
                    Appt t = a[i];
                    a[i] = a[j];
                    a[j] = t;
                    swaps++;
                }
            }
        }
        Appt t = a[i + 1];
        a[i + 1] = a[high];
        a[high] = t;
        swaps++;
        return i + 1;
    }

    public static void main(String[] args) {
        Appt[] sample = {
            new Appt(3, 930), new Appt(1, 945), new Appt(2, 915),
            new Appt(1, 910), new Appt(4, 900)
        };
        System.out.println("Sample Trace (Selection Sort):");
        System.out.println("Initial: " + Arrays.toString(sample));
        selectionSort(sample, true);

        int n = 5000;
        Random r = new Random(7);
        Appt[] base = new Appt[n];
        for (int i = 0; i < n; i++) {
            base[i] = new Appt(1 + r.nextInt(4), 800 + r.nextInt(500));
        }

        Appt[] a1 = Arrays.copyOf(base, n);
        Appt[] a2 = Arrays.copyOf(base, n);

        long t1 = System.currentTimeMillis();
        selectionSort(a1, false);
        long selMs = System.currentTimeMillis() - t1;
        int selSwaps = swaps;

        swaps = 0;
        long t2 = System.currentTimeMillis();
        quickSort(a2, 0, a2.length - 1);
        long qckMs = System.currentTimeMillis() - t2;
        int qckSwaps = swaps;

        System.out.println("\n5,000 Appointments Benchmark:");
        System.out.println("Selection Sort -> Swaps: " + selSwaps + " | Time: " + selMs + " ms");
        System.out.println("Quick Sort     -> Swaps: " + qckSwaps + " | Time: " + qckMs + " ms");
    }
}


/*
output
Sample Trace (Selection Sort):
Initial: [(U3, T930), (U1, T945), (U2, T915), (U1, T910), (U4, T900)]
Pass 1: [(U1, T910), (U1, T945), (U2, T915), (U3, T930), (U4, T900)]
Pass 2: [(U1, T910), (U1, T945), (U2, T915), (U3, T930), (U4, T900)]
Pass 3: [(U1, T910), (U1, T945), (U2, T915), (U3, T930), (U4, T900)]

5,000 Appointments Benchmark:
Selection Sort -> Swaps: 4994 | Time: 102 ms
Quick Sort     -> Swaps: 39249 | Time: 4 ms

we need to sort patient appointments by urgency first and arrival time second
so i traced selection sort passes on a small sample and benchmarked against quick sort
quick sort finishes sorting 5000 appointments in a few milliseconds compared to selection sort
*/
