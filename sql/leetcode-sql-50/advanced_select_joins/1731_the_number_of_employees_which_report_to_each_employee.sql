-- Problem:    1731. The Number of Employees Which Report to Each Employee
-- Link:       https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/
-- Difficulty: Easy
-- Pattern:    Self join (manager to reports) + COUNT and AVG per manager
-- Notes:      Learnt to identify the granularity first: one row per manager.

SELECT e1.employee_id, e1.name, COUNT(e2.reports_to) AS reports_count, ROUND (AVG(e2.age), 0) AS average_age FROM Employees e1
JOIN Employees e2
WHERE e1.employee_id = e2.reports_to
GROUP BY e1.employee_id, e1.name
ORDER BY e1.employee_id
