import java.util.*;

public class Task3 {

    public static void main(String[] args) {
        String[] orderIds = {"O101", "O102", "O103", "O104", "O105"};
        String[] customerIds = {"C1", "C2", "C1", "C3", "C2"};
        double[] amounts = {500.0, 250.0, 500.0, 700.0, 250.0};
        String[] minutes = {"10:15", "10:16", "10:15", "10:18", "10:20"};

        HashSet<String> seen = new HashSet<>();
        System.out.println("Checking duplicate orders (same customer, amount, minute):");

        for (int i = 0; i < orderIds.length; i++) {
            String key = customerIds[i] + "-" + amounts[i] + "-" + minutes[i];
            if (!seen.add(key)) {
                System.out.println("Duplicate found -> " + orderIds[i] + " (" + customerIds[i] + ", $" + amounts[i] + " at " + minutes[i] + ")");
            }
        }

        System.out.println("Time Complexity : O(n)");
        System.out.println("Space Complexity: O(n)");
    }
}


/*
output
Checking duplicate orders (same customer, amount, minute):
Duplicate found -> O103 (C1, $500.0 at 10:15)
Time Complexity : O(n)
Space Complexity: O(n)

we need to catch duplicate orders with the same customer amount and minute
so i combined those three fields into one key and stored each key in a hashset
if add returns false the key already exists so we report the duplicate in linear time
*/
