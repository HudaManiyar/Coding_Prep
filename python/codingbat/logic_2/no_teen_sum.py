# Problem:    no_teen_sum
# Link:       https://codingbat.com/prob/p100347
# Section:    Logic-2
# Pattern:    Helper function applied to each value
# Notes:      - A helper function (fix_teen) keeps the teen rule in one place instead of
#               repeating it for a, b and c.
#             - n in [13, 14, 17, 18, 19] replaces a long chain of or conditions, and
#               leaving out 15 and 16 handles the exception.

def no_teen_sum(a, b, c):

  def fix_teen(n):
    return 0 if n in [13, 14, 17, 18, 19] else n

  return fix_teen(a) + fix_teen(b) + fix_teen(c)
