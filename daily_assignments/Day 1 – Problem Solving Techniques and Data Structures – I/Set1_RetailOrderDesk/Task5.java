import java.util.*;

public class Task5 {

    static List<Integer> greedyCoins(int[] coins, int amount) {
        Arrays.sort(coins);
        List<Integer> res = new ArrayList<>();
        for (int i = coins.length - 1; i >= 0; i--) {
            while (amount >= coins[i]) {
                amount -= coins[i];
                res.add(coins[i]);
            }
        }
        return res;
    }

    static List<Integer> dpCoins(int[] coins, int amount) {
        int[] dp = new int[amount + 1];
        int[] pick = new int[amount + 1];
        Arrays.fill(dp, amount + 1);
        dp[0] = 0;

        for (int a = 1; a <= amount; a++) {
            for (int c : coins) {
                if (c <= a && dp[a - c] + 1 < dp[a]) {
                    dp[a] = dp[a - c] + 1;
                    pick[a] = c;
                }
            }
        }

        List<Integer> res = new ArrayList<>();
        int cur = amount;
        while (cur > 0) {
            res.add(pick[cur]);
            cur -= pick[cur];
        }
        return res;
    }

    public static void main(String[] args) {
        int[] standard = {1, 2, 5, 10, 20, 50, 100, 200, 500};
        System.out.println("Greedy for 387: " + greedyCoins(standard, 387));

        int[] failSet = {1, 3, 4};
        System.out.println("Greedy fails on {1,3,4} for 6: " + greedyCoins(failSet, 6));
        System.out.println("DP optimal on {1,3,4} for 6  : " + dpCoins(failSet, 6));
    }
}


/*
output
Greedy for 387: [200, 100, 50, 20, 10, 5, 2]
Greedy fails on {1,3,4} for 6: [4, 1, 1]
DP optimal on {1,3,4} for 6  : [3, 3]

we want to make change for an amount using the fewest coins possible
greedy works for standard coins by picking the largest coin first but fails on custom sets
so i used dynamic programming to check smaller subproblems and always find the optimal coins
*/
