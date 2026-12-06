-- Problem:    1211. Queries Quality and Percentage
-- Link:       https://leetcode.com/problems/queries-quality-and-percentage/
-- Difficulty: Easy
-- Pattern:    Conditional aggregation (SUM(CASE WHEN ...)) + AVG
-- Notes:      - Learnt that CASE WHEN can be used inside aggregate functions to calculate
--               values based on a condition.
--             - Learnt that CASE WHEN creates a temporary value for each row; it doesn't
--               create a permanent column in the table.
--             - Learnt that SUM(CASE WHEN ...) is called conditional aggregation, which is
--               useful for conditional counts, percentages and other grouped calculations.
--             - Learnt to use a subquery when a separate result is needed, such as a global
--               count, and conditional aggregation when calculating something
--               conditionally within existing groups.

SELECT query_name, ROUND(AVG(rating/position), 2) AS quality,
ROUND(SUM(CASE WHEN rating < 3 THEN 1 ELSE 0 END)/Count(*)  * 100, 2) AS poor_query_percentage
FROM Queries
GROUP BY query_name
