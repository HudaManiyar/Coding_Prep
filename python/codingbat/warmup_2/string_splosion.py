# Problem:    string_splosion
# Link:       https://codingbat.com/prob/p118366
# Section:    Warmup-2
# Pattern:    Concatenate growing prefixes (slicing)
# Notes:      NIL

def string_splosion(str):
  new = ""
  for i in range(len(str)):
    new += str[0:i+1].strip()

  return new
