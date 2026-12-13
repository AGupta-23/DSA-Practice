# Write your MySQL query statement below

SELECT "Low Salary" as category,
    SUM(CASE
        WHEN income<20000 THEN 1
        ELSE 0
        END)
        AS accounts_count
    FROM Accounts


UNION

SELECT "Average Salary" as category,
    SUM(CASE
        WHEN income BETWEEN 20000 AND 50000 THEN 1
        ELSE 0
        END)
        AS accounts_count
    FROM Accounts


UNION

SELECT "High Salary" as category,
    SUM(CASE
        WHEN income > 50000 THEN 1
        ELSE 0
        END)
        AS accounts_count
    FROM Accounts
;

