class Solution:
    def maxProduct(self, nums: List[int]) -> int:
        currMax = nums[0]
        currMin = nums[0]
        ans = nums[0]

        for num in nums[1:]:
            if num < 0:
                currMax, currMin = currMin, currMax

            currMax = max(num, currMax * num)
            currMin = min(num, currMin * num)

            ans = max(ans, currMax)

        return ans