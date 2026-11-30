# Problem:    array123
# Link:       https://codingbat.com/prob/p193604
# Section:    Warmup-2
# Pattern:    Sliding window with list slicing
# Notes:      - Compare a slice to a list (nums[i:i+3] == [1,2,3]) to check a whole
#               sequence in one step.
#             - Window-based loops can use range(len(x) - (window_size - 1)) to avoid
#               off-by-one errors and short slices at the end.

def array123(nums):
  for i in range(len(nums)):
    if nums[i:i+3] == [1,2,3]:
      return True

  return False
