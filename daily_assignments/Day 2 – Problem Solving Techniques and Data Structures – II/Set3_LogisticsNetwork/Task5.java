import java.util.*;

public class Task5 {

    static boolean isHubPalindrome(String routeDescription) {
        if (routeDescription == null || routeDescription.trim().isEmpty()) {
            return true;
        }

        String[] rawTokens = routeDescription.trim().split("[^A-Za-z0-9]+");
        List<String> hubs = new ArrayList<>();
        for (String token : rawTokens) {
            if (!token.isEmpty()) {
                hubs.add(token.toUpperCase());
            }
        }

        int left = 0;
        int right = hubs.size() - 1;
        while (left < right) {
            if (!hubs.get(left).equals(hubs.get(right))) {
                return false;
            }
            left++;
            right--;
        }
        return true;
    }

    public static void main(String[] args) {
        String[] routes = {
            "DEL -> BOM -> HYD -> bom -> del",
            "BLR | MAA | COK | maa | BLR",
            "HYD - PNQ - AMD",
            "DEL",
            ""
        };

        for (String route : routes) {
            System.out.println("Route: \"" + route + "\" -> Palindrome? " + isHubPalindrome(route));
        }
    }
}

/*
output
Route: "DEL -> BOM -> HYD -> bom -> del" -> Palindrome? true
Route: "BLR | MAA | COK | maa | BLR" -> Palindrome? true
Route: "HYD - PNQ - AMD" -> Palindrome? false
Route: "DEL" -> Palindrome? true
Route: "" -> Palindrome? true

we need to check if a delivery route reads the same forward and backward by hub code
so i removed separators converted all hub codes to uppercase and stored them in a list
then i used two pointers from front and back to verify every mirror pair matches
*/
