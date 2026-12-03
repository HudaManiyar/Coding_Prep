# Problem:    has22
# Link:       https://codingbat.com/prob/p119308
# Section:    List-2
# Pattern:    Compare each element with the next one
# Notes:      - range(len(nums) - 1) stops one early, so nums[i+1] never goes past the
#               end of the list.
#             - zip(nums, nums[1:]) pairs each item with the next one without manual
#               i+1 math, e.g. any(a == 2 and b == 2 for a, b in zip(nums, nums[1:])).

def has22(nums):
  for i in range(len(nums) - 1):
    if nums[i] == 2 and nums[i+1] == 2:
      return True

  return False
