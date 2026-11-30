# Problem:    string_splosion
# Link:       https://codingbat.com/prob/p118366
# Section:    Warmup-2
# Pattern:    Concatenate growing prefixes (slicing)
# Notes:      - Learnt that str[0:i+1] gives a prefix that grows by one character on each
#               pass of the loop.
#             - Learnt that slicing never errors, even past the end of the string; it just
#               returns whatever exists. Direct indexing (str[i]) errors when out of range.
#             - Learnt that .strip() removes spaces from both ends, so it can change the
#               result when the string contains spaces.

def string_splosion(str):
  new = ""
  for i in range(len(str)):
    new += str[0:i+1].strip()

  return new
