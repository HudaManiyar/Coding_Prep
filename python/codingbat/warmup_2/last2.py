# Problem:    last2
# Link:       https://codingbat.com/prob/p145834
# Section:    Warmup-2
# Pattern:    Sliding window to count substring matches
# Notes:      NIL

def last2(str):
  sub = str[-2:]
  count = 0
  for i in range(len(str)-2):
    if str[i:i+2] == sub:
      count += 1
  return count
