# Problem:    sum67
# Link:       https://codingbat.com/prob/p108886
# Section:    List-2
# Pattern:    while loop with variable-size jumps to skip a section
# Notes:      - A while loop suits variable-size jumps (skip until a 7), which a
#               for/range() loop can't do on its own.
#             - The counter has to be set up before the loop (i = 0) and increased in
#               every branch; missing it in even one branch causes an infinite loop.
#             - The inner while reuses i on purpose, so it carries the outer loop past
#               the skipped section. Reusing a name by accident would break the loop.

def sum67(arr):
  total = 0
  i = 0

  while i < len(arr):
    if arr[i] == 6:
      while arr[i] != 7:
        i += 1
      i += 1
    else:
      total += arr[i]
      i += 1

  return total
