# Problem:    string_match
# Link:       https://codingbat.com/prob/p182414
# Section:    Warmup-2
# Pattern:    Compare length-2 windows at the same position in two strings
# Notes:      - Loop only up to the shorter string with min(len(a), len(b)), so both
#               strings have a character at every position checked.
#             - range(min(len(a), len(b)) - 1) stops before the last position, so every
#               slice is a full pair and the length checks aren't needed.
#             - zip(a, b) pairs two sequences position by position and stops at the
#               shorter one, another way to walk both strings together.

def string_match(a, b):

  count = 0

  for i in range(min(len(a), len(b))):
    if len(a[i:i+2]) > 1 and len(b[i:i+2]) > 1:
      if(a[i:i+2] == b[i:i+2]):
        count += 1

  return count
