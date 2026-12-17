import java.util.*;

class StatementItem {
    int seq;
    String desc;
    int time;
    double amount;

    StatementItem(int seq, String desc, int time, double amount) {
        this.seq = seq;
        this.desc = desc;
        this.time = time;
        this.amount = amount;
    }
}

public class Task2 {

    static void insertionSort(StatementItem[] a) {
        for (int i = 1; i < a.length; i++) {
            StatementItem key = a[i];
            int j = i - 1;
            while (j >= 0 && a[j].time > key.time) {
                a[j + 1] = a[j];
                j--;
            }
            a[j + 1] = key;
        }
    }

    static void mergeSort(StatementItem[] a, int left, int right) {
        if (left >= right) {
            return;
        }
        int mid = (left + right) / 2;
        mergeSort(a, left, mid);
        mergeSort(a, mid + 1, right);
        merge(a, left, mid, right);
    }

    static void merge(StatementItem[] a, int left, int mid, int right) {
        StatementItem[] temp = new StatementItem[right - left + 1];
        int i = left, j = mid + 1, k = 0;

        while (i <= mid && j <= right) {
            if (a[i].time <= a[j].time) {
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
        StatementItem[] s1 = {
            new StatementItem(1, "SALARY_CREDIT", 1015, 3000),
            new StatementItem(2, "ATM_WITHDRAW", 1015, 200),
            new StatementItem(3, "GROCERY", 830, 80),
            new StatementItem(4, "ATM_FEE", 1015, 5)
        };
        StatementItem[] s2 = Arrays.copyOf(s1, s1.length);

        insertionSort(s1);
        mergeSort(s2, 0, s2.length - 1);

        System.out.println("Stable Statement Sort (Insertion Sort):");
        for (StatementItem item : s1) {
            System.out.println("Time " + item.time + " | Seq #" + item.seq + " | " + item.desc + " | $" + item.amount);
        }
        System.out.println("Notice Seq #1 -> #2 -> #4 order is preserved at Time 1015.");
    }
}


/*
output
Stable Statement Sort (Insertion Sort):
Time 830 | Seq #3 | GROCERY | $80.0
Time 1015 | Seq #1 | SALARY_CREDIT | $3000.0
Time 1015 | Seq #2 | ATM_WITHDRAW | $200.0
Time 1015 | Seq #4 | ATM_FEE | $5.0
Notice Seq #1 -> #2 -> #4 order is preserved at Time 1015.

bank transactions at the exact same timestamp must keep their original sequence order
so i used stable sorting algorithms like insertion sort and merge sort
both keep equal timestamp items in the same order without mixing up sequence numbers
*/
