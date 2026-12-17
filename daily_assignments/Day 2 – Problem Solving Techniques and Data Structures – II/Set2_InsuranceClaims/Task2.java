import java.util.*;

public class Task2 {

    static class Claim {
        String claimId;
        String policyNumber;
        String incidentDate;

        Claim(String claimId, String policyNumber, String incidentDate) {
            this.claimId = claimId;
            this.policyNumber = policyNumber;
            this.incidentDate = incidentDate;
        }
    }

    static String normalizeKey(String policyNumber, String incidentDate) {
        String cleanPolicy = policyNumber.replaceAll("\\s+", "").toUpperCase();
        String cleanDate = incidentDate.replaceAll("\\s+", "").toUpperCase();
        return cleanPolicy + "|" + cleanDate;
    }

    static List<String> findDuplicates(List<Claim> claims) {
        List<String> duplicates = new ArrayList<>();
        if (claims == null || claims.isEmpty()) {
            return duplicates;
        }

        Map<String, String> seen = new HashMap<>();
        for (Claim c : claims) {
            String key = normalizeKey(c.policyNumber, c.incidentDate);
            if (seen.containsKey(key)) {
                duplicates.add(c.claimId + " duplicates " + seen.get(key) + " (key: " + key + ")");
            } else {
                seen.put(key, c.claimId);
            }
        }
        return duplicates;
    }

    public static void main(String[] args) {
        System.out.println("Test 1 (Empty list): " + findDuplicates(Collections.emptyList()));

        List<Claim> claims = Arrays.asList(
            new Claim("CLM-01", "POL-1001", "2026-04-10"),
            new Claim("CLM-02", "POL-1002", "2026-04-11"),
            new Claim("CLM-03", "  pol-1001 ", "2026-04-10"),
            new Claim("CLM-04", "POL - 1002", " 2026 - 04 - 11 "),
            new Claim("CLM-05", "POL-1001", "2026-04-10"),
            new Claim("CLM-06", "POL-1003", "2026-04-12")
        );

        System.out.println("\nTest 2 (Exact & Near-Duplicates):");
        List<String> dupes = findDuplicates(claims);
        for (String d : dupes) {
            System.out.println("  ALERT -> " + d);
        }

        System.out.println("\nCollision Handling Explanation:");
        System.out.println("  Java HashMap hashes keys into buckets. If two different keys map to the same");
        System.out.println("  bucket (collision), HashMap stores them in a linked list inside that bucket");
        System.out.println("  (and converts the chain to a Red-Black tree if > 8 entries), using equals() to match.");
    }
}

/*
output
Test 1 (Empty list): []

Test 2 (Exact & Near-Duplicates):
  ALERT -> CLM-03 duplicates CLM-01 (key: POL-1001|2026-04-10)
  ALERT -> CLM-04 duplicates CLM-02 (key: POL-1002|2026-04-11)
  ALERT -> CLM-05 duplicates CLM-01 (key: POL-1001|2026-04-10)

Collision Handling Explanation:
  Java HashMap hashes keys into buckets. If two different keys map to the same
  bucket (collision), HashMap stores them in a linked list inside that bucket
  (and converts the chain to a Red-Black tree if > 8 entries), using equals() to match.

duplicate claims often differ only in extra spaces or uppercase and lowercase letters
so i removed spaces and converted policy number and date to uppercase before hashing
hashmap catches these duplicates quickly and handles collisions using bucket chains and trees
*/
