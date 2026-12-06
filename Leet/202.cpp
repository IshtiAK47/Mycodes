class Solution {
public:
    bool isHappy(int n) {
        // Use a set to keep track of numbers we've seen
        std::set<int> seen;
        while (n != 1 && seen.find(n) == seen.end()) {
            seen.insert(n);
            n = getSquareSum(n);
        }
        return n == 1;
    }

private:
    int getSquareSum(int n) {
        int sum = 0;
        while (n > 0) {
            int digit = n % 10;
            sum += digit * digit;
            n /= 10;
        }
        return sum;
    }
};