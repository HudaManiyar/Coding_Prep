# Problem:    missing_char
# Link:       https://codingbat.com/prob/p149524
# Section:    Warmup-1
# Pattern:    Build a new string, skipping one index
# Notes:      Use range(len(x)) only when the position is needed, as here to compare each
#             index with n. Otherwise, loop over the values directly.

def missing_char(str, n):
  new = ""
  for i in range(len(str)):
    while i != n:
      new += str[i]
      break
  return new.strip()
