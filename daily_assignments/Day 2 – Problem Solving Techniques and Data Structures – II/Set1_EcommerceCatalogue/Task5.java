import java.util.*;

public class Task5 {

    static List<String> findPairs(int[] sortedOrders, int target) {
        List<String> pairs = new ArrayList<>();
        if (sortedOrders == null || sortedOrders.length < 2) {
            return pairs;
        }

        int left = 0;
        int right = sortedOrders.length - 1;

        while (left < right) {
            int sum = sortedOrders[left] + sortedOrders[right];
            if (sum == target) {
                pairs.add("(" + sortedOrders[left] + ", " + sortedOrders[right] + ")");
                int leftVal = sortedOrders[left];
                int rightVal = sortedOrders[right];
                while (left < right && sortedOrders[left] == leftVal) left++;
                while (left < right && sortedOrders[right] == rightVal) right--;
            } else if (sum < target) {
                left++;
            } else {
                right--;
            }
        }
        return pairs;
    }

    public static void main(String[] args) {
        int[] orderValues = {150, 200, 250, 250, 350, 400, 500, 600, 750, 800, 850};
        int giftCard = 1000;

        System.out.println("Sorted order values: " + Arrays.toString(orderValues));
        System.out.println("Gift-card target   : " + giftCard);
        System.out.println("Matching pairs     : " + findPairs(orderValues, giftCard));
        System.out.println("Target 1999 pairs  : " + findPairs(orderValues, 1999));
    }
}

/*
output
Sorted order values: [150, 200, 250, 250, 350, 400, 500, 600, 750, 800, 850]
Gift-card target   : 1000
Matching pairs     : [(150, 850), (200, 800), (250, 750), (400, 600)]
Target 1999 pairs  : []

the order values are already sorted from lowest to highest
so i put one pointer at the start and one at the end and moved them inward
whenever both values add up to the gift card amount i saved the pair
*/
