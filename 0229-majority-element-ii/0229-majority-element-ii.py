class Solution:
    def majorityElement(self, v: list[int]) -> list[int]:
        n=len(v)
        ele1=None
        cnt1=0
        ele2=None
        cnt2=0

        for i in range(n):
            if cnt1==0 and v[i]!=ele2:
                cnt1+=1
                ele1=v[i]
            elif cnt2==0 and v[i]!=ele1:
                cnt2+=1
                ele2=v[i]
            elif v[i]==ele1: cnt1+=1
            elif v[i]==ele2: cnt2+=1

            else: 
                cnt1-=1
                cnt2-=1

        cnt1=0
        cnt2=0
        for i in range(n):
            if v[i]==ele1:
                cnt1+=1
            elif v[i]==ele2:
                cnt2+=1
        
        ls=[]
        if cnt1>(n//3): ls.append(ele1)
        if cnt2>(n//3): ls.append(ele2)
        return ls



        