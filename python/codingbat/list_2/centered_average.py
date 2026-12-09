# Problem:    centered_average
# Link:       https://codingbat.com/prob/p126968
# Section:    List-2
# Pattern:    Total minus max and min, then integer division
# Notes:      - max() and min() work directly on the whole list, so subtracting them from
#               the total removes exactly one copy of each.
#             - .index() returns only the first occurrence, so Solution 2 also skips just
#               one copy of the largest and smallest values.
#             - Solution 2 fails when all values are equal, e.g. [7, 7, 7]: max and min
#               share the same index, so only one value is skipped instead of two.

# Solution 1
def centered_average(nums):

  sum = 0

  for i in range(len(nums)):
    sum += nums[i]

  center = sum - max(nums) - min(nums)

  return center//(len(nums)-2)

# Solution 2
# sum = 0
# average = 0
# i = 0
#
# for i in range(len(nums)):
#   if i != nums.index(max(nums)) and i != nums.index(min(nums)):
#     sum += nums[i]
#
# print(sum//(len(nums)-2))
