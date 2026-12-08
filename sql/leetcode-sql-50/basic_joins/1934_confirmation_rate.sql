-- Problem:     1934. Confirmation Rate
-- Link:        https://leetcode.com/problems/confirmation-rate/
-- Difficulty:  Medium
-- Pattern:     LEFT JOIN + conditional aggregation (SUM(CASE WHEN ...) / COUNT(*))
-- Notes:       - Learnt conditional aggregation using CASE WHEN.
--              - Learnt LEFT JOIN and NULL handling: always consider how aggregate
--                functions behave on unmatched rows after a LEFT JOIN.
--              - Learnt that this can be simplified to AVG(CASE WHEN condition THEN 1
--                ELSE 0 END). AVG ignores NULL values, so when calculating proportions
--                with AVG and CASE WHEN, remember to include ELSE 0.
-- Explanation: The confirmation rate for each user is the number of confirmed messages
--              divided by the total number of confirmation requests. To include every
--              registered user, even those who never requested confirmation, I LEFT JOIN
--              Signups to Confirmations on user_id. SUM(CASE WHEN ...) gives 1 for each
--              confirmed message and 0 otherwise, so the sum is the number of confirmed
--              messages, and dividing by COUNT(*) gives the rate. For users with no
--              requests, the LEFT JOIN produces one row with NULL values: CASE WHEN
--              returns 0 and COUNT(*) returns 1, so the rate is 0. GROUP BY user_id gives
--              one row per user, and ROUND rounds the rate to 2 decimal places.

SELECT s.user_id,
       ROUND(
           SUM(CASE WHEN c.action = 'confirmed'
                    THEN 1 ELSE 0 END) / COUNT(*),
           2
       ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
ON s.user_id = c.user_id
GROUP BY s.user_id;
