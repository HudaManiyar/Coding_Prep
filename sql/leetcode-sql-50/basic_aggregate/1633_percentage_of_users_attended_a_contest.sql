-- Problem:    1633. Percentage of Users Attended a Contest
-- Link:       https://leetcode.com/problems/percentage-of-users-attended-a-contest/
-- Difficulty: Easy
-- Pattern:    Percentage with a scalar subquery (or CROSS JOIN) as the denominator
-- Notes:      - Learnt that when the denominator is a single value that doesn't need to be
--               matched row by row with Register, it can come from a scalar subquery
--               inside the calculation.
--             - Learnt that a JOIN isn't needed just because two tables are involved.
--               First check whether rows from both tables actually need to be matched.
--             - COUNT(*) works here because each row in Register is one registration, and
--               the composite key (contest_id, user_id) prevents duplicate registrations
--               for the same user in the same contest.
--             - Learnt that ORDER BY with multiple columns sorts in the order written, and
--               each later column breaks ties.
--             - Learnt (solution #2) that CROSS JOIN can attach a single calculated value,
--               like a total count, to every row of another table so it can be used in
--               grouped calculations.

#1
SELECT contest_id, ROUND((COUNT(*)/(SELECT COUNT(*) FROM Users)) * 100, 2) AS percentage
FROM Register
GROUP BY contest_id
ORDER BY percentage DESC, contest_id ASC

#2
SELECT r.contest_id,
       ROUND(COUNT(*) * 100.0 / u.total_users, 2) AS percentage
FROM Register r
CROSS JOIN (SELECT COUNT(*) AS total_users FROM Users) u
GROUP BY r.contest_id, u.total_users
ORDER BY percentage DESC, r.contest_id ASC;
