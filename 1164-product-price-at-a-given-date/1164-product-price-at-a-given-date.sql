With cte as(
    select *,
    RANK() OVER(PARTITION BY product_id
                ORDER BY change_date desc
            ) AS r
    FROM Products
    WHERE change_date<="2019-08-16"
)

SELECT product_id, new_price as price
FROM cte
WHERE r = 1

UNION 

SELECT product_id, 
    10 as price
FROM Products
WHERE product_id NOT IN (SELECT product_id FROM cte)
