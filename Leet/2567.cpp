class Solution {
public:
    int minimizeSum(vector<int>& nums) {
        std::sort(nums.begin(), nums.end());
        int n = nums.size();
        int option1 = nums[n - 1] - nums[2]; // Remove the two smallest elements
        int option2 = nums[n - 3] - nums[0]; // Remove the two largest elements
        int option3 = nums[n - 2] - nums[1]; // Remove the smallest and largest elements

        return std::min({option1, option2, option3});
        
    }
};