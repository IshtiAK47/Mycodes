#include <iostream>
#include <vector>

using namespace std;

class Solution {
public:
    vector<int> selfDividingNumbers(int left, int right) {
        vector<int> ans;
        for (int num = left; num <= right; ++num) {
            int temp = num;
            bool isValid = true;

            while (temp > 0) {
                int digit = temp % 10;
                if (digit == 0 || num % digit != 0) {
                    isValid = false;
                    break;
                }
                temp /= 10;
            }

            if (isValid) {
                ans.push_back(num);
            }
        }
        return ans;
    }
};

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int left, right;
    if (cin >> left >> right) {
        Solution sol;
        vector<int> result = sol.selfDividingNumbers(left, right);

        for (size_t i = 0; i < result.size(); ++i) {
            if (i > 0) cout << ' ';
            cout << result[i];
        }
        cout << '\n';
    }

    return 0;
}
