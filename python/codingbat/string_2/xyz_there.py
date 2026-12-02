# Problem:    xyz_there
# Link:       https://codingbat.com/prob/p149391
# Section:    String-2
# Pattern:    Sliding window with a check on the previous character
# Notes:      - Check i == 0 before str[i-1]: at i = 0, str[-1] wraps around to the last
#               character instead of erroring, which causes a silent bug.
#             - The commented one-liner works because every ".xyz" also contains an
#               "xyz", so str.count("xyz") > str.count(".xyz") means at least one "xyz"
#               has no period before it.
#             - .find() only returns the first occurrence, so it can't check every "xyz".

def xyz_there(str):

  # return str.count("xyz") > str.count(".xyz")

  for i in range(len(str)-2):
    if str[i:i+3] == "xyz":
      if i == 0 or str[i-1] != ".":
        return True

  return False
