import java.util.*;

public class Task4 {

    public static void main(String[] args) {
        int[] hourlyParcels = {
            45, 32, 28, 25, 30, 55,
            110, 185, 240, 290, 310, 280,
            260, 295, 360, 410, 390, 350,
            275, 210, 165, 120, 85, 60
        };

        int k = 4;
        int windowSum = 0;
        for (int i = 0; i < k; i++) {
            windowSum += hourlyParcels[i];
        }

        int maxSum = windowSum;
        int bestStart = 0;

        for (int i = k; i < hourlyParcels.length; i++) {
            windowSum += hourlyParcels[i] - hourlyParcels[i - k];
            if (windowSum > maxSum) {
                maxSum = windowSum;
                bestStart = i - k + 1;
            }
        }

        double maxAvg = (double) maxSum / k;
        int[] bestWindowValues = Arrays.copyOfRange(hourlyParcels, bestStart, bestStart + k);

        System.out.println("Hourly parcel counts (24h): " + Arrays.toString(hourlyParcels));
        System.out.printf("Best 4-hour window        : %02d:00 to %02d:00%n", bestStart, bestStart + k);
        System.out.println("Parcels in best window    : " + Arrays.toString(bestWindowValues));
        System.out.println("Total parcels in window   : " + maxSum);
        System.out.printf("Highest 4-hour average    : %.2f parcels/hour%n", maxAvg);
    }
}

/*
output
Hourly parcel counts (24h): [45, 32, 28, 25, 30, 55, 110, 185, 240, 290, 310, 280, 260, 295, 360, 410, 390, 350, 275, 210, 165, 120, 85, 60]
Best 4-hour window        : 14:00 to 18:00
Parcels in best window    : [360, 410, 390, 350]
Total parcels in window   : 1510
Highest 4-hour average    : 377.50 parcels/hour

we have 24 hourly parcel counts and want the peak 4 hour average
so i used a 4 hour sliding window that adds the incoming hour and drops the oldest hour
this finds the window with the highest total and average parcels in a single pass
*/
