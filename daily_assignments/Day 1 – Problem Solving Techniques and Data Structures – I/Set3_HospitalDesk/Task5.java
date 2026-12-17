import java.util.*;

class Slot {
    String name;
    int start;
    int end;

    Slot(String name, int start, int end) {
        this.name = name;
        this.start = start;
        this.end = end;
    }
}

public class Task5 {

    static int maxAppointmentsDP(Slot[] slots) {
        Arrays.sort(slots, (a, b) -> a.end - b.end);
        int n = slots.length;
        int[] dp = new int[n];

        for (int i = 0; i < n; i++) {
            int prev = -1;
            for (int j = i - 1; j >= 0; j--) {
                if (slots[j].end <= slots[i].start) {
                    prev = j;
                    break;
                }
            }
            int take = 1 + (prev != -1 ? dp[prev] : 0);
            int skip = (i > 0) ? dp[i - 1] : 0;
            dp[i] = Math.max(take, skip);
        }
        return dp[n - 1];
    }

    static int greedyEarliestStart(Slot[] slots) {
        Slot[] copy = Arrays.copyOf(slots, slots.length);
        Arrays.sort(copy, (a, b) -> a.start - b.start);
        int count = 0, lastEnd = -1;
        for (Slot s : copy) {
            if (s.start >= lastEnd) {
                count++;
                lastEnd = s.end;
            }
        }
        return count;
    }

    static int greedyShortestDuration(Slot[] slots) {
        Slot[] copy = Arrays.copyOf(slots, slots.length);
        Arrays.sort(copy, (a, b) -> (a.end - a.start) - (b.end - b.start));
        List<Slot> picked = new ArrayList<>();
        for (Slot c : copy) {
            boolean overlap = false;
            for (Slot p : picked) {
                if (c.start < p.end && p.start < c.end) {
                    overlap = true;
                    break;
                }
            }
            if (!overlap) {
                picked.add(c);
            }
        }
        return picked.size();
    }

    public static void main(String[] args) {
        Slot[] slots = {
            new Slot("S1", 0, 180),
            new Slot("S2", 10, 60),
            new Slot("S3", 50, 75),
            new Slot("S4", 60, 120),
            new Slot("S5", 120, 175),
            new Slot("S6", 170, 190),
            new Slot("S7", 175, 240),
            new Slot("S8", 240, 300)
        };

        System.out.println("Greedy (Earliest Start)   : " + greedyEarliestStart(slots) + " appointments");
        System.out.println("Greedy (Shortest Duration): " + greedyShortestDuration(slots) + " appointments");
        System.out.println("Dynamic Programming       : " + maxAppointmentsDP(slots) + " appointments");
    }
}


/*
output
Greedy (Earliest Start)   : 2 appointments
Greedy (Shortest Duration): 3 appointments
Dynamic Programming       : 5 appointments

we want to fit the maximum number of non overlapping appointments into a doctor schedule
greedy choices like earliest start or shortest slot can block better combinations later
dynamic programming sorts by end time and picks the best non overlapping count overall
*/
