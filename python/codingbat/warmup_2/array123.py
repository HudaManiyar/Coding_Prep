# Problem:    array123
# Link:       https://codingbat.com/prob/p193604
# Section:    Warmup-2
# Pattern:    Sliding window with list slicing
# Notes:      NIL

def array123(nums):
  for i in range(len(nums)):
    if nums[i:i+3] == [1,2,3]:
      return True

  return False
