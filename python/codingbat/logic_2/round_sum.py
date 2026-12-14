# Problem:    round_sum
# Link:       https://codingbat.com/prob/p179960
# Section:    Logic-2
# Pattern:    Helper function + rounding with // and %
# Notes:      - num % 10 gives the last digit and num // 10 drops it, so 10 * (num // 10)
#               rounds down and 10 * (num // 10 + 1) rounds up.
#             - A conditional expression (x if condition else y) picks between rounding
#               up and down in one line.
#             - The helper function keeps the rounding rule in one place instead of
#               repeating it for a, b and c.

def round_sum(a, b, c):

  def round10(num):
    return 10*((num//10) + 1) if (num%10) >= 5 else 10*(num//10)


  return round10(a) + round10(b) + round10(c)
