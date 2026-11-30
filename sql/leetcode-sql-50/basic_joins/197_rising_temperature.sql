-- Problem:    197. Rising Temperature
-- Link:       https://leetcode.com/problems/rising-temperature/
-- Difficulty: Easy
-- Pattern:    Self join on a date condition (DATE_ADD)
-- Notes:      - Use a self join when the data to compare is in the same table.
--               Aliases treat the table as two separate copies: w1 is the current day and
--               w2 is the previous day.
--             - A JOIN condition doesn't have to match IDs or keys. It can be any
--               condition that links the rows you need.
--             - In analytical queries, especially self joins, rows are often
--               linked by dates, ranges, values or other logical conditions.
--             - DATE_ADD() adds an interval to a date. DATEDIFF() and DATE_SUB() can
--               solve this too.

SELECT w1.Id FROM Weather w1
JOIN Weather w2 ON
DATE_ADD(w2.recordDate, INTERVAL 1 DAY) = w1.recordDate
WHERE w1.temperature > w2.temperature
