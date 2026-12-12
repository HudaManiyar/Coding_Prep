-- Problem:    1193. Monthly Transactions I
-- Link:       https://leetcode.com/problems/monthly-transactions-i/
-- Difficulty: Medium
-- Pattern:    GROUP BY month and country + conditional aggregation
-- Notes:      - Learnt DATE_FORMAT(date_column, 'format') for extracting and formatting
--               dates, e.g. DATE_FORMAT(trans_date, '%Y-%m') for the month.
--             - Learnt conditional aggregation for both conditional counting and
--               conditional summing, using actual column values (amount) instead of
--               just 1 and 0.
--             - Learnt to calculate conditional and unconditional aggregates in the same
--               query without JOINs or subqueries.
--             - Learnt to GROUP BY multiple columns and aliases.
--             - Learnt that a JOIN isn't needed when all the required information is in
--               a single table.
--             - Learnt that when asked to summarise records, think of grouping and
--               aggregation rather than immediately considering a self join.
--             - Learnt to always ask what one row of the final output should represent.
--               This helps identify the grouping columns.

SELECT DATE_FORMAT(trans_date, '%Y-%m') AS month, country, COUNT(*) AS trans_count,
SUM(CASE WHEN state = 'approved' THEN 1 ELSE 0 END) AS approved_count, SUM(amount) AS trans_total_amount, SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM Transactions
GROUP BY month, country
