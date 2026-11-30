# Problem:    last2
# Link:       https://codingbat.com/prob/p145834
# Section:    Warmup-2
# Pattern:    Sliding window to count substring matches
# Notes:      - Learnt that negative indexing (str[-2:]) gets the last characters without
#               calculating the length.
#             - Learnt that range(len(str)-2) stops before the final pair, so the end
#               substring isn't counted against itself.
#             - Learnt that .count(sub) only counts non-overlapping matches (e.g. in 'xxxx'),
#               which is why a manual sliding window is needed here.

def last2(str):
  sub = str[-2:]
  count = 0
  for i in range(len(str)-2):
    if str[i:i+2] == sub:
      count += 1
  return count
