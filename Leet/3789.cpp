class Solution {
public:
    long long minimumCost(int cost1, int cost2, int costBoth, int need1, int need2) {
     //leetcode 3789
        long long ans = 0;
        if (cost1 + cost2 <= costBoth) {
            ans += (long long)cost1 * need1 + (long long)cost2 * need2;
        } else {
            int both = min(need1, need2);
            ans += (long long)both * costBoth;
            need1 -= both;
            need2 -= both;
            ans += (long long)need1 * cost1 + (long long)need2 * cost2;
        }
        return ans;
};