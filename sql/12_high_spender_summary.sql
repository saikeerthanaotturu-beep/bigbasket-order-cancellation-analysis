WITH customer_spend AS (
    SELECT
        c.customer_id,
        SUM(o.order_value) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.status = 'delivered'
    GROUP BY c.customer_id
),
average_spend AS (
    SELECT AVG(total_spent) AS average_inr
    FROM customer_spend
)
SELECT
    ROUND(a.average_inr, 2) AS average_inr,
    SUM(
        CASE
            WHEN c.total_spent > a.average_inr THEN 1
            ELSE 0
        END
    ) AS customers_above
FROM customer_spend c
CROSS JOIN average_spend a;