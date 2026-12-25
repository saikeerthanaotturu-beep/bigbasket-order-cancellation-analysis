-- 06_high_spenders.sql
-- Identify the highest-spending customers.

SELECT
    c.customer_id,
    c.customer_name,
    c.sign_up_channel,

    COUNT(o.order_id) AS total_orders,

    SUM(o.order_value) AS total_spent,

    ROUND(AVG(o.order_value), 2) AS average_order_value

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.status = 'delivered'

GROUP BY
    c.customer_id,
    c.customer_name,
    c.sign_up_channel

HAVING COUNT(o.order_id) >= 2

ORDER BY
    total_spent DESC

LIMIT 10;