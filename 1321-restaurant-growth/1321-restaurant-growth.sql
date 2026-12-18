# Write your MySQL query statement below
WITH cte1 AS(
    SELECT visited_on,
    SUM(amount) as t_amount
    FROM Customer
    GROUP BY visited_on
),

cte2 AS(
    SELECT visited_on,
    SUM(t_amount) OVER(ORDER BY visited_on 
                    ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)
                    AS amount,
    ROUND(AVG(t_amount) OVER(ORDER BY visited_on 
                    ROWS BETWEEN 6 PRECEDING AND CURRENT ROW),2) 
                    AS average_amount
    FROM cte1
)

SELECT *
FROM cte2
WHERE visited_on>=(SELECT visited_on 
                    FROM cte2
                    ORDER BY visited_on
                    LIMIT 1) + 6 ;