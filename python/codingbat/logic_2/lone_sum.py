# Problem:    lone_sum
# Link:       https://codingbat.com/prob/p143951
# Section:    Logic-2
# Pattern:    Conditional expressions added together
# Notes:      - x if condition else y is a one-line if/else that gives a value, so each
#               number adds itself or 0 to the sum.
#             - Order of conditions matters in the if/elif version: a == b == c is the more
#               specific case, so it has to be checked before a == b.

# Solution 1
# if a == b == c:
#   print(0)
# elif a == b:
#   print(c)
# elif a == c:
#   print(b)
# elif b == c:
#   print(a)
# else:
#   print(a + b + c)

# Solution 2
def lone_sum(a, b, c):

  return (a if a != b and a != c else 0) + (b if b != a and b != c else 0) + (c if c != a and c != b else 0)
