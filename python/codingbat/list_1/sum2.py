# Problem:    sum2
# Link:       https://codingbat.com/prob/p192589
# Section:    List-1
# Pattern:    Built-in sum() on a slice
# Notes:      - sum(nums[:2]) handles every length in one line: the slice gives 0, 1 or 2
#               elements, and sum([]) is 0.
#             - Built-ins like len(), sum(), max() and min() work on whole lists and
#               often remove the need for a loop or an if/else chain.

def sum2(nums):

  return sum(nums[:2])

  # if len(nums) > 0:
  #   if len(nums) >= 2:
  #     return nums[0] + nums[1]
  #   else:
  #     return nums[0]
  # else:
  #   return 0
