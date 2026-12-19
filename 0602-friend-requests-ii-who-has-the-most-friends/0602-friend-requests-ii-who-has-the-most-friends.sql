# Write your MySQL query statement below
WITH cte as(
    SELECT requester_id as id,
            accepter_id
            FROM RequestAccepted
    UNION
    SELECT accepter_id as id,
            requester_id 
            FROM RequestAccepted
)

SELECT id, COUNT(id) AS num
FROM cte
GROUP BY id
ORDER BY num DESC
LIMIT 1