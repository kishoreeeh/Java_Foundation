import java.util.*;

public class Task3 {

    public static void main(String[] args) {
        int n = 10000;
        String[] bookings = new String[n];
        Random r = new Random(3);
        for (int i = 0; i < n; i++) {
            int patientId = 200001 + r.nextInt(2000);
            int slot = 9 + r.nextInt(8);
            bookings[i] = patientId + "-SLOT" + slot;
        }

        long t1 = System.currentTimeMillis();
        HashSet<String> set = new HashSet<>();
        int hashConflicts = 0;
        for (int i = 0; i < n; i++) {
            if (!set.add(bookings[i])) {
                hashConflicts++;
            }
        }
        long hashMs = System.currentTimeMillis() - t1;

        long t2 = System.currentTimeMillis();
        ArrayList<String> list = new ArrayList<>();
        int listConflicts = 0;
        for (int i = 0; i < n; i++) {
            boolean found = false;
            for (int j = 0; j < list.size(); j++) {
                if (list.get(j).equals(bookings[i])) {
                    found = true;
                    break;
                }
            }
            if (found) {
                listConflicts++;
            } else {
                list.add(bookings[i]);
            }
        }
        long listMs = System.currentTimeMillis() - t2;

        System.out.println("Double-booked conflicts: " + hashConflicts + " (List scan: " + listConflicts + ")");
        System.out.println("HashSet O(n) time  : " + hashMs + " ms");
        System.out.println("List Scan O(n^2)   : " + listMs + " ms");
    }
}


/*
output
Double-booked conflicts: 2598 (List scan: 2598)
HashSet O(n) time  : 33 ms
List Scan O(n^2)   : 734 ms

we need to detect double booked patient slots across 10000 appointments
scanning an arraylist for every entry takes quadratic time and runs slowly
using a hashset checks each booking in constant time and finds all conflicts much faster
*/
