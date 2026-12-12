-- Problem:    1045. Customers Who Bought All Products
-- Link:       https://leetcode.com/problems/customers-who-bought-all-products/
-- Difficulty: Medium
-- Pattern:    Relational division (HAVING COUNT(DISTINCT) = scalar subquery)
-- Notes:      - Learnt the relational division pattern. Recognise it from keywords like
--               all, every, each or entire set. Thought process: unique required items
--               satisfied = total required items.
--             - Learnt that a question with two tables doesn't always need a JOIN.
--               Sometimes you only need a value calculated independently from the
--               other table.
--             - Learnt that a RIGHT JOIN here would make every product appear in the
--               result, but wouldn't make every product appear for every customer.
--             - Learnt that both counts work on the records within each customer group,
--               not independently on the original tables.
--             - Learnt scalar subqueries: a subquery that returns a single value (one
--               column, at most one row) and can be used as an expression in the outer
--               query. It keeps the solution dynamic and can be correlated or
--               non-correlated.
--             - Learnt that an aggregate function can be used in HAVING even if it isn't
--               in the SELECT clause.
--             - Learnt to establish the mathematical logic and output granularity before
--               deciding which SQL concepts to use.

SELECT customer_id
FROM Customer
GROUP BY customer_id
HAVING COUNT(DISTINCT product_key) = (SELECT COUNT(*) FROM Product)
