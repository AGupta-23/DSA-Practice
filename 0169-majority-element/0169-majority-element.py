class Solution:
    def majorityElement(self, nums: list[int]) -> int:
        n = len(nums)
        
        count=0
        candidate=None

        for num in nums:
            if count==0:
                candidate = num
            if num == candidate:
                count+=1
            else: count-=1

        cnt = 0
        for num in nums:
            if num==candidate: cnt+=1
            if cnt>n/2: return num