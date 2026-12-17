import java.util.*;

public class Task3 {

    public static void main(String[] args) {
        String[] accounts = {"A101", "A102", "A101", "A101"};
        String[] merchants = {"AMAZON", "UBER", "AMAZON", "AMAZON"};
        double[] amounts = {500.0, 200.0, 500.0, 500.0};
        int[] timeSeconds = {1000, 1020, 1045, 2000};

        HashMap<String, ArrayList<Integer>> map = new HashMap<>();

        for (int i = 0; i < accounts.length; i++) {
            String key = accounts[i] + "-" + amounts[i] + "-" + merchants[i];
            if (!map.containsKey(key)) {
                map.put(key, new ArrayList<>());
            } else {
                for (int prevTime : map.get(key)) {
                    if (Math.abs(timeSeconds[i] - prevTime) <= 60) {
                        System.out.println("Duplicate posting -> " + accounts[i] + ", " + merchants[i]
                                + ", $" + amounts[i] + " (" + (timeSeconds[i] - prevTime) + "s apart)");
                    }
                }
            }
            map.get(key).add(timeSeconds[i]);
        }
    }
}


/*
output
Duplicate posting -> A101, AMAZON, $500.0 (45s apart)

we need to flag duplicate postings happening within 60 seconds for the same account and merchant
so i stored previous timestamps in a hashmap keyed by account amount and merchant
whenever a new transaction matches within 60 seconds of an earlier one it prints an alert
*/
