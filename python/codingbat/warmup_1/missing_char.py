# Problem:    missing_char
# Link:       https://codingbat.com/prob/p149524
# Section:    Warmup-1
# Pattern:    Build a new string, skipping one index
# Notes:      NIL

def missing_char(str, n):
  new = ""
  for i in range(len(str)):
    while i != n:
      new += str[i]
      break
  return new.strip()
