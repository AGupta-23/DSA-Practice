class Solution:
    def lengthOfLastWord(self, s: str) -> int:

        i = len(s) - 1
        cnt = 0

        # Skip trailing spaces
        while i >= 0 and s[i] == ' ':
            i -= 1

        # Count last word characters
        while i >= 0 and s[i] != ' ':
            cnt += 1
            i -= 1

        return cnt