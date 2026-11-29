-- Problem:    1075. Project Employees I
-- Link:       https://leetcode.com/problems/project-employees-i/
-- Difficulty: Easy
-- Pattern:    INNER JOIN + average per group
-- Notes:      Learnt that when joining two tables through a foreign key, you use the column(s)
--             that link the tables. That doesn't mean you must use every column of a
--             composite key.

SELECT p.project_id, ROUND(SUM(e.experience_years)/COUNT(p.project_id), 2) AS average_years FROM Project p
JOIN Employee e
ON p.employee_id = e.employee_id
GROUP BY p.project_id
