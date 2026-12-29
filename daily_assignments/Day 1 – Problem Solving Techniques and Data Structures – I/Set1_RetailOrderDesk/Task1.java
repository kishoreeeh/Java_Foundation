import java.io.*;
import java.util.*;

public class Task1 {

    static int linearSearch(int[] ids, int target) {
        for (int i = 0; i < ids.length; i++) {
            if (ids[i] == target) {
                return i;
            }
        }
        return -1;
    }

    static int binarySearch(int[] ids, int target) {
        int left = 0;
        int right = ids.length - 1;
        while (left <= right) {
            int mid = (left + right) / 2;
            if (ids[mid] == target) {
                return mid;
            } else if (ids[mid] < target) {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }
        return -1;
    }

    static void createCsvIfMissing(String fileName) throws IOException {
        File file = new File(fileName);
        if (file.exists()) {
            return;
        }
        Random r = new Random(1);
        PrintWriter pw = new PrintWriter(new FileWriter(file));
        pw.println("orderId,customerId,amount,createdAt");
        for (int i = 0; i < 50000; i++) {
            int id = 100001 + i;
            String cust = "C" + (1 + r.nextInt(1000));
            double amt = 50 + r.nextInt(2000);
            String time = "10:" + String.format("%02d", r.nextInt(60));
            pw.println(id + "," + cust + "," + amt + "," + time);
        }
        pw.close();
    }

    public static void main(String[] args) throws IOException {
        createCsvIfMissing("orders.csv");

        int n = 50000;
        int[] orderIds = new int[n];
        String[] customerIds = new String[n];
        double[] amounts = new double[n];
        String[] createdAt = new String[n];

        BufferedReader br = new BufferedReader(new FileReader("orders.csv"));
        br.readLine();
        String line;
        int idx = 0;
        while ((line = br.readLine()) != null && idx < n) {
            String[] p = line.split(",");
            orderIds[idx] = Integer.parseInt(p[0]);
            customerIds[idx] = p[1];
            amounts[idx] = Double.parseDouble(p[2]);
            createdAt[idx] = p[3];
            idx++;
        }
        br.close();

        Random r = new Random(10);
        int[] targets = new int[1000];
        for (int i = 0; i < 1000; i++) {
            targets[i] = 100001 + r.nextInt(n);
        }

        long t1 = System.currentTimeMillis();
        for (int i = 0; i < 1000; i++) {
            linearSearch(orderIds, targets[i]);
        }
        long linTime = System.currentTimeMillis() - t1;

        long t2 = System.currentTimeMillis();
        for (int i = 0; i < 1000; i++) {
            binarySearch(orderIds, targets[i]);
        }
        long binTime = System.currentTimeMillis() - t2;

        int pos = binarySearch(orderIds, 125000);
        System.out.println("Loaded orders: " + idx);
        System.out.println("Sample lookup ID 125000 -> " + customerIds[pos] + ", $" + amounts[pos] + " at " + createdAt[pos]);
        System.out.println("1,000 lookups Linear Search time: " + linTime + " ms");
        System.out.println("1,000 lookups Binary Search time: " + binTime + " ms");
    }
}


/*
output
Loaded orders: 50000
Sample lookup ID 125000 -> C384, $1610.0 at 10:03
1,000 lookups Linear Search time: 25 ms
1,000 lookups Binary Search time: 0 ms

we need to load 50000 orders from csv and find an order id quickly
so i compared linear search which checks every element with binary search on sorted ids
binary search cuts the range in half each step and finishes 1000 lookups much faster
*/
