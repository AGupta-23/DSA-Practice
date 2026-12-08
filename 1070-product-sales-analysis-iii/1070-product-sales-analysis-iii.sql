# Write your MySQL query statement below
WITH cte as(
    SELECT product_id,
    MIN(YEAR) as year
    FROM Sales
    GROUP BY product_id
)

SELECT s.product_id, s.year as first_year, s.quantity, s.price
FROM Sales s
INNER JOIN cte c
ON s.product_id = c.product_id
AND s.year=c.year;
