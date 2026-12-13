-- Problem:    1070. Product Sales Analysis III
-- Link:       https://leetcode.com/problems/product-sales-analysis-iii/
-- Difficulty: Medium
-- Pattern:    First year per group via tuple comparison with a MIN() subquery
-- Notes:      - Learnt that this uses a non-scalar, non-correlated, multi-column subquery
--               together with tuple comparison.
--             - Learnt that the grouping happens only inside the subquery; the outer
--               query still has access to every individual sales record.
--             - Learnt that a scalar subquery returns a single value, while a non-scalar
--               subquery can return multiple rows or columns.
--             - Learnt that a non-correlated subquery can run independently of the outer
--               query.
--             - Learnt tuple comparison: (column1, column2) IN (subquery) matches several
--               column values together.
--             - Learnt the logical order of execution. Inner query: FROM Sales -> GROUP BY
--               -> SELECT. Outer query: FROM -> WHERE -> SELECT.
--             - Learnt that Easy problems usually test individual SQL concepts, while
--               Medium problems test combining several concepts and turning a
--               requirement into multiple logical steps.
--             - Learnt to avoid thinking about JOINs or self joins before fully
--               establishing what information is required.
--             - Learnt to focus on problem-solving logic first and SQL syntax second.
--             - Learnt that a problem solved with guidance is not necessarily mastered.
--               The real test is reproducing the reasoning and solution independently,
--               and recognising and applying the same pattern to a different question.

SELECT product_id, year AS first_year, quantity, price FROM Sales
WHERE (product_id, year) IN (
    SELECT product_id, MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
)
