# Problem:    missing_char
# Link:       https://codingbat.com/prob/p149524
# Section:    Warmup-1
# Pattern:    Build a new string, skipping one index
# Notes:      - Learnt to use range(len(x)) only when the position is needed, as here to
#               compare each index with n. Otherwise, loop over the values directly.
#             - Learnt that a while loop with a break at the end runs at most once, so it
#               behaves like an if.
#             - Learnt that naming a variable after a built-in, like str, shadows it and
#               can cause confusing errors later.

def missing_char(str, n):
  new = ""
  for i in range(len(str)):
    while i != n:
      new += str[i]
      break
  return new.strip()
