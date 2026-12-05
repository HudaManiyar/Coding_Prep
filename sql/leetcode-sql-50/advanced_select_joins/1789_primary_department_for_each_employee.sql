-- Problem:    1789. Primary Department for Each Employee
-- Link:       https://leetcode.com/problems/primary-department-for-each-employee/
-- Difficulty: Easy
-- Pattern:    GROUP BY + HAVING, combined with UNION
-- Notes:      - Learnt that adding more columns to GROUP BY changes the grouping
--               granularity. For example, GROUP BY employee_id, department_id creates a
--               separate group for each employee-department combination.
--             - Learnt that HAVING doesn't make non-aggregated columns valid in the SELECT
--               clause. Even if HAVING guarantees only one value remains in a group, SQL
--               may still require an aggregate function to retrieve it.
--             - Learnt that MIN() or MAX() can retrieve a column's value without adding it
--               to GROUP BY.
--             - Learnt to always write queries that are valid under ONLY_FULL_GROUP_BY.
--             - Learnt that UNION combines results and removes duplicate rows, while
--               UNION ALL keeps the duplicates.

SELECT employee_id, MIN(department_id) AS department_id
FROM Employee
GROUP BY employee_id
HAVING COUNT(department_id) = 1
UNION
SELECT DISTINCT employee_id, department_id
FROM Employee
WHERE primary_flag = 'Y'
ORDER BY employee_id
