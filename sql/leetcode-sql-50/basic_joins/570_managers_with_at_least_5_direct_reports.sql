-- Problem:     570. Managers with at Least 5 Direct Reports
-- Link:        https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
-- Difficulty:  Medium
-- Pattern:     Self join + GROUP BY + HAVING COUNT
-- Notes:       - Problem understanding: the output is the manager's name, with one row
--                per manager, for managers with 5 or more direct reports.
--              - Learnt to self join Employee: e1 is the manager and e2 is the employees
--                reporting to that manager.
--              - Learnt that the JOIN gives one row per manager-employee pair, so a manager
--                appears once per direct report. E.g. if John has ID 101 and five
--                employees have managerId 101, the JOIN produces five rows for John.
--              - Learnt to GROUP BY both id and name (one group per unique ID-name pair),
--                so two managers with the same name aren't combined.
--              - Learnt that HAVING filters after grouping, and that COUNT(*) counts all
--                rows, including rows with NULL values, while COUNT(column) counts only
--                rows where that column is not NULL.
-- Explanation: We need managers with at least five direct reports, one row per manager.
--              The Employee table holds both employees and managers, so I used a self
--              join: e1 is the manager and e2 is the employees reporting to them, joined
--              on e1.id = e2.managerId. I grouped by manager ID and name to get one record
--              per unique manager. Each joined row is one direct report, so
--              COUNT(e2.managerId) counts the reports in each group. Finally, HAVING keeps
--              only the managers with at least five.

SELECT e1.name
FROM Employee e1
JOIN Employee e2
    ON e1.id = e2.managerId
GROUP BY e1.id, e1.name
HAVING COUNT(e2.managerId) >= 5;
