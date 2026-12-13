# SQL

## LeetCode SQL 50

Solutions are grouped by the study plan's sections:

| Section | Folder |
|---|---|
| Select | [`select/`](leetcode-sql-50/select/) |
| Basic Joins | [`basic_joins/`](leetcode-sql-50/basic_joins/) |
| Basic Aggregate Functions | [`basic_aggregate/`](leetcode-sql-50/basic_aggregate/) |
| Sorting and Grouping | [`sorting_grouping/`](leetcode-sql-50/sorting_grouping/) |
| Advanced Select and Joins | [`advanced_select_joins/`](leetcode-sql-50/advanced_select_joins/) |
| Subqueries | [`subqueries/`](leetcode-sql-50/subqueries/) |
| Advanced String Functions / Regex / Clause | [`advanced_string_functions/`](leetcode-sql-50/advanced_string_functions/) |

## Progress

| # | Problem | Difficulty | Topic | Pattern | Solution |
|---|---|---|---|---|---|
| 595 | [Big Countries](https://leetcode.com/problems/big-countries/) | Easy | select | WHERE with OR | [sql](leetcode-sql-50/select/595_big_countries.sql) |
| 577 | [Employee Bonus](https://leetcode.com/problems/employee-bonus/) | Easy | basic_joins | LEFT JOIN + IS NULL check | [sql](leetcode-sql-50/basic_joins/577_employee_bonus.sql) |
| 1683 | [Invalid Tweets](https://leetcode.com/problems/invalid-tweets/) | Easy | select | String length filter (CHAR_LENGTH) | [sql](leetcode-sql-50/select/1683_invalid_tweets.sql) |
| 620 | [Not Boring Movies](https://leetcode.com/problems/not-boring-movies/) | Easy | basic_aggregate | Modulo filter + ORDER BY | [sql](leetcode-sql-50/basic_aggregate/620_not_boring_movies.sql) |
| 1581 | [Customer Who Visited but Did Not Make Any Transactions](https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/) | Easy | basic_joins | LEFT JOIN anti-join + GROUP BY COUNT | [sql](leetcode-sql-50/basic_joins/1581_customer_who_visited_but_did_not_make_any_transactions.sql) |
| 596 | [Classes With at Least 5 Students](https://leetcode.com/problems/classes-with-at-least-5-students/) | Easy | sorting_grouping | GROUP BY + HAVING | [sql](leetcode-sql-50/sorting_grouping/596_classes_with_at_least_5_students.sql) |
| 2356 | [Number of Unique Subjects Taught by Each Teacher](https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/) | Easy | sorting_grouping | COUNT(DISTINCT) + GROUP BY | [sql](leetcode-sql-50/sorting_grouping/2356_number_of_unique_subjects_taught_by_each_teacher.sql) |
| 619 | [Biggest Single Number](https://leetcode.com/problems/biggest-single-number/) | Easy | sorting_grouping | GROUP BY + HAVING in a subquery | [sql](leetcode-sql-50/sorting_grouping/619_biggest_single_number.sql) |
| 610 | [Triangle Judgement](https://leetcode.com/problems/triangle-judgement/) | Easy | advanced_select_joins | CASE WHEN (triangle inequality) | [sql](leetcode-sql-50/advanced_select_joins/610_triangle_judgement.sql) |
| 1667 | [Fix Names in a Table](https://leetcode.com/problems/fix-names-in-a-table/) | Easy | advanced_string_functions | String functions (UPPER, LOWER, LEFT, SUBSTRING, CONCAT) | [sql](leetcode-sql-50/advanced_string_functions/1667_fix_names_in_a_table.sql) |
| 1757 | [Recyclable and Low Fat Products](https://leetcode.com/problems/recyclable-and-low-fat-products/) | Easy | select | WHERE with AND | [sql](leetcode-sql-50/select/1757_recyclable_and_low_fat_products.sql) |
| 584 | [Find Customer Referee](https://leetcode.com/problems/find-customer-referee/) | Easy | select | WHERE with NULL handling (!= OR IS NULL) | [sql](leetcode-sql-50/select/584_find_customer_referee.sql) |
| 1148 | [Article Views I](https://leetcode.com/problems/article-views-i/) | Easy | select | SELECT DISTINCT + comparing two columns | [sql](leetcode-sql-50/select/1148_article_views_i.sql) |
| 1378 | [Replace Employee ID With The Unique Identifier](https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/) | Easy | basic_joins | Outer join (RIGHT JOIN) | [sql](leetcode-sql-50/basic_joins/1378_replace_employee_id_with_the_unique_identifier.sql) |
| 1068 | [Product Sales Analysis I](https://leetcode.com/problems/product-sales-analysis-i/) | Easy | basic_joins | INNER JOIN | [sql](leetcode-sql-50/basic_joins/1068_product_sales_analysis_i.sql) |
| 197 | [Rising Temperature](https://leetcode.com/problems/rising-temperature/) | Easy | basic_joins | Self join on a date condition | [sql](leetcode-sql-50/basic_joins/197_rising_temperature.sql) |
| 1280 | [Students and Examinations](https://leetcode.com/problems/students-and-examinations/) | Easy | basic_joins | CROSS JOIN + LEFT JOIN + COUNT(column) | [sql](leetcode-sql-50/basic_joins/1280_students_and_examinations.sql) |
| 1251 | [Average Selling Price](https://leetcode.com/problems/average-selling-price/) | Easy | basic_aggregate | LEFT JOIN on a date range + weighted average | [sql](leetcode-sql-50/basic_aggregate/1251_average_selling_price.sql) |
| 1661 | [Average Time of Process per Machine](https://leetcode.com/problems/average-time-of-process-per-machine/) | Easy | basic_joins | Self join to pair start/end rows + average | [sql](leetcode-sql-50/basic_joins/1661_average_time_of_process_per_machine.sql) |
| 1075 | [Project Employees I](https://leetcode.com/problems/project-employees-i/) | Easy | basic_aggregate | INNER JOIN + average per group | [sql](leetcode-sql-50/basic_aggregate/1075_project_employees_i.sql) |
| 1633 | [Percentage of Users Attended a Contest](https://leetcode.com/problems/percentage-of-users-attended-a-contest/) | Easy | basic_aggregate | Percentage with a scalar subquery denominator | [sql](leetcode-sql-50/basic_aggregate/1633_percentage_of_users_attended_a_contest.sql) |
| 1729 | [Find Followers Count](https://leetcode.com/problems/find-followers-count/) | Easy | sorting_grouping | GROUP BY + COUNT | [sql](leetcode-sql-50/sorting_grouping/1729_find_followers_count.sql) |
| 1211 | [Queries Quality and Percentage](https://leetcode.com/problems/queries-quality-and-percentage/) | Easy | basic_aggregate | Conditional aggregation (SUM(CASE WHEN ...)) | [sql](leetcode-sql-50/basic_aggregate/1211_queries_quality_and_percentage.sql) |
| 1731 | [The Number of Employees Which Report to Each Employee](https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/) | Easy | advanced_select_joins | Self join + COUNT and AVG per manager | [sql](leetcode-sql-50/advanced_select_joins/1731_the_number_of_employees_which_report_to_each_employee.sql) |
| 1789 | [Primary Department for Each Employee](https://leetcode.com/problems/primary-department-for-each-employee/) | Easy | advanced_select_joins | GROUP BY + HAVING, combined with UNION | [sql](leetcode-sql-50/advanced_select_joins/1789_primary_department_for_each_employee.sql) |
| 1141 | [User Activity for the Past 30 Days I](https://leetcode.com/problems/user-activity-for-the-past-30-days-i/) | Easy | sorting_grouping | Date range filter + GROUP BY + COUNT(DISTINCT) | [sql](leetcode-sql-50/sorting_grouping/1141_user_activity_for_the_past_30_days_i.sql) |
| 570 | [Managers with at Least 5 Direct Reports](https://leetcode.com/problems/managers-with-at-least-5-direct-reports/) | Medium | basic_joins | Self join + GROUP BY + HAVING COUNT | [sql](leetcode-sql-50/basic_joins/570_managers_with_at_least_5_direct_reports.sql) |
| 1934 | [Confirmation Rate](https://leetcode.com/problems/confirmation-rate/) | Medium | basic_joins | LEFT JOIN + conditional aggregation | [sql](leetcode-sql-50/basic_joins/1934_confirmation_rate.sql) |
| 1193 | [Monthly Transactions I](https://leetcode.com/problems/monthly-transactions-i/) | Medium | basic_aggregate | GROUP BY month and country + conditional aggregation | [sql](leetcode-sql-50/basic_aggregate/1193_monthly_transactions_i.sql) |
| 1045 | [Customers Who Bought All Products](https://leetcode.com/problems/customers-who-bought-all-products/) | Medium | sorting_grouping | Relational division (HAVING COUNT(DISTINCT) = scalar subquery) | [sql](leetcode-sql-50/sorting_grouping/1045_customers_who_bought_all_products.sql) |
| 1070 | [Product Sales Analysis III](https://leetcode.com/problems/product-sales-analysis-iii/) | Medium | sorting_grouping | First year per group via tuple comparison | [sql](leetcode-sql-50/sorting_grouping/1070_product_sales_analysis_iii.sql) |
