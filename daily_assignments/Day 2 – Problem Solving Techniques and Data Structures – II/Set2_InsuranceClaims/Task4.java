public class Task4 {

    static void findLongestSpike(String label, int[] dailyClaims) {
        if (dailyClaims == null || dailyClaims.length == 0) {
            System.out.println(label + " -> Empty input, longest run = 0 days");
            return;
        }

        int left = 0;
        int maxLen = 0;
        int bestStart = -1;
        int bestEnd = -1;

        for (int right = 0; right < dailyClaims.length; right++) {
            if (dailyClaims[right] <= 100) {
                left = right + 1;
            } else {
                int currentLen = right - left + 1;
                if (currentLen > maxLen) {
                    maxLen = currentLen;
                    bestStart = left;
                    bestEnd = right;
                }
            }
        }

        if (maxLen == 0) {
            System.out.println(label + " -> No day exceeded 100 claims (longest run = 0 days)");
        } else {
            System.out.println(label + " -> Longest run = " + maxLen + " consecutive days"
                    + " (Day " + (bestStart + 1) + " to Day " + (bestEnd + 1) + ")");
        }
    }

    public static void main(String[] args) {
        findLongestSpike("Test 1 (Empty)", new int[]{});
        findLongestSpike("Test 2 (All <= 100)", new int[]{80, 100, 95, 60});
        findLongestSpike("Test 3 (Regional storm spike)",
                new int[]{85, 110, 125, 100, 105, 140, 155, 160, 90, 130, 130});
        findLongestSpike("Test 4 (Duplicate/tied runs, first max kept)",
                new int[]{120, 130, 50, 140, 140});
    }
}

/*
output
Test 1 (Empty) -> Empty input, longest run = 0 days
Test 2 (All <= 100) -> No day exceeded 100 claims (longest run = 0 days)
Test 3 (Regional storm spike) -> Longest run = 4 consecutive days (Day 5 to Day 8)
Test 4 (Duplicate/tied runs, first max kept) -> Longest run = 2 consecutive days (Day 1 to Day 2)

we need to find the longest streak of days where claims crossed 100
so i used a sliding window that expands each day claims are above 100
when a day has 100 or fewer claims the window resets and starts counting again
*/
