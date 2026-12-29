public class Task4 {

    static String formatMinute(int minuteOfDay) {
        int hour = minuteOfDay / 60;
        int min = minuteOfDay % 60;
        return String.format("%02d:%02d", hour, min);
    }

    public static void main(String[] args) {
        int totalMinutes = 24 * 60;
        int windowSize = 3 * 60;

        int[] rpm = new int[totalMinutes];
        for (int m = 0; m < totalMinutes; m++) {
            int hour = m / 60;
            int base = 120 + (m % 17) * 5;
            if (hour >= 18 && hour < 21) {
                base += 450;
            } else if (hour >= 12 && hour < 14) {
                base += 200;
            }
            rpm[m] = base;
        }

        long windowSum = 0;
        for (int i = 0; i < windowSize; i++) {
            windowSum += rpm[i];
        }

        long maxSum = windowSum;
        int bestStart = 0;

        for (int i = windowSize; i < totalMinutes; i++) {
            windowSum += rpm[i] - rpm[i - windowSize];
            if (windowSum > maxSum) {
                maxSum = windowSum;
                bestStart = i - windowSize + 1;
            }
        }

        int bestEnd = bestStart + windowSize - 1;
        double avgRpm = (double) maxSum / windowSize;

        System.out.println("Total minutes analyzed : " + totalMinutes);
        System.out.println("Sliding window size    : " + windowSize + " minutes (3 hours)");
        System.out.println("Busiest 3-hour window  : " + formatMinute(bestStart) + " to " + formatMinute(bestEnd));
        System.out.println("Total requests in peak : " + maxSum);
        System.out.printf("Average RPM in peak    : %.2f req/min%n", avgRpm);
    }
}

/*
output
Total minutes analyzed : 1440
Sliding window size    : 180 minutes (3 hours)
Busiest 3-hour window  : 18:00 to 20:59
Total requests in peak : 109905
Average RPM in peak    : 610.58 req/min

we want to find the busiest 3 hour period across 1440 minutes in a day
so i used a fixed sliding window of 180 minutes that moves one minute at a time
this finds the highest traffic sum and average in one fast pass without repeating sums
*/
