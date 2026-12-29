import java.util.*;

public class Task2 {

    static class ParcelInfo {
        String trackingNo;
        String currentHub;
        String status;
        List<String> scanHistory = new ArrayList<>();

        ParcelInfo(String trackingNo) {
            this.trackingNo = trackingNo;
        }
    }

    static class TrackingSystem {
        private final Map<String, ParcelInfo> parcelMap = new HashMap<>();
        private final Map<String, Set<String>> scannedHubsByParcel = new HashMap<>();

        public void recordScan(String trackingNo, String hubCode, String status) {
            parcelMap.putIfAbsent(trackingNo, new ParcelInfo(trackingNo));
            scannedHubsByParcel.putIfAbsent(trackingNo, new HashSet<>());

            ParcelInfo info = parcelMap.get(trackingNo);
            Set<String> visitedHubs = scannedHubsByParcel.get(trackingNo);

            if (!visitedHubs.add(hubCode)) {
                System.out.println("ALERT: Parcel " + trackingNo + " scanned TWICE at hub " + hubCode + "!");
            } else {
                info.currentHub = hubCode;
                info.status = status;
                info.scanHistory.add(hubCode + " (" + status + ")");
            }
        }

        public ParcelInfo lookup(String trackingNo) {
            return parcelMap.get(trackingNo);
        }
    }

    public static void main(String[] args) {
        TrackingSystem system = new TrackingSystem();

        system.recordScan("TRK-5001", "DEL", "Dispatched");
        system.recordScan("TRK-5002", "BOM", "In Transit");
        system.recordScan("TRK-5001", "HYD", "Arrived at Hub");
        system.recordScan("TRK-5001", "HYD", "Arrived at Hub");
        system.recordScan("TRK-5002", "BLR", "Out for Delivery");
        system.recordScan("TRK-5002", "BOM", "Re-scanned");
        system.recordScan("TRK-5001", "MAA", "Delivered");

        System.out.println("\n=== Parcel Tracking Lookup ===");
        for (String id : new String[]{"TRK-5001", "TRK-5002", "TRK-9999"}) {
            ParcelInfo p = system.lookup(id);
            if (p == null) {
                System.out.println(id + " -> Not found in system.");
            } else {
                System.out.println(id + " -> Current Hub: " + p.currentHub
                        + ", Status: " + p.status + ", History: " + p.scanHistory);
            }
        }
    }
}

/*
output
ALERT: Parcel TRK-5001 scanned TWICE at hub HYD!
ALERT: Parcel TRK-5002 scanned TWICE at hub BOM!

=== Parcel Tracking Lookup ===
TRK-5001 -> Current Hub: MAA, Status: Delivered, History: [DEL (Dispatched), HYD (Arrived at Hub), MAA (Delivered)]
TRK-5002 -> Current Hub: BLR, Status: Out for Delivery, History: [BOM (In Transit), BLR (Out for Delivery)]
TRK-9999 -> Not found in system.

we need quick parcel lookup by tracking number so i used a hashmap
i also kept a set of visited hubs for each parcel to track where it was scanned
if the same hub appears again in that set the program flags a double scan alert
*/
